$targets = @(
    @{ url = "http://www.motormate.co.kr/sub/sub1_3.php"; type = "CERT"; prefix = "cert" },
    @{ url = "http://www.motormate.co.kr/sub/sub3_1.php"; type = "CASE"; prefix = "case1" },
    @{ url = "http://www.motormate.co.kr/sub/sub3_2.php"; type = "CASE"; prefix = "case2" },
    @{ url = "http://www.motormate.co.kr/sub/sub3_3.php"; type = "CASE"; prefix = "case3" }
)

$sql = New-Object System.Collections.Generic.List[string]
$sql.Add("USE motormate;")
$sql.Add("SET NAMES utf8mb4;")

$totalCount = 0

foreach ($t in $targets) {
    try {
        $wc = New-Object System.Net.WebClient
        $bytes = $wc.DownloadData($t.url)
        $html = [System.Text.Encoding]::UTF8.GetString($bytes)
        if ($html -match 'charset=euc-kr|charset=ks_c_5601') {
            $html = [System.Text.Encoding]::GetEncoding(51949).GetString($bytes)
        }

        # 본문 영역 추출
        $body = $html
        if ($html -match '(?is)<body[^>]*>([\s\S]*?)</body>') { $body = $Matches[1] }
        $body = $body -replace '(?is)<script[\s\S]*?</script>|<style[\s\S]*?</style>', ''

        # <img> 태그 기준으로 이미지와 인접 alt / 캡션 텍스트 추출
        $imgMatches = [regex]::Matches($body, '(?is)<img\b[^>]*>')
        $idx = 1
        foreach ($m in $imgMatches) {
            $tag = $m.Value
            if ($tag -notmatch 'src=["'']([^"'']+\.(?:jpg|jpeg|png|gif))["'']') { continue }
            $src = $Matches[1]
            if ($src -match 'logo|btn|icon|menu|top|bg|dot|bullet|line|title|sub_tit|quick|copy|foot|banner') { continue }

            $alt = ""
            if ($tag -match 'alt=["'']([^"'']*)["'']') { $alt = $Matches[1].Trim() }

            # 이미지 뒤쪽 350자 이내의 텍스트 노드에서 제목/요약 추출
            $afterStart = $m.Index + $m.Length
            $afterLen = [Math]::Min(350, $body.Length - $afterStart)
            $afterHtml = if ($afterLen -gt 0) { $body.Substring($afterStart, $afterLen) } else { "" }
            $nearText = (($afterHtml -replace '<[^>]+>', ' ') -replace '&nbsp;', ' ' -replace '\s+', ' ').Trim()
            if ($nearText.Length -gt 80) { $nearText = $nearText.Substring(0, 80).Trim() }

            $title = if ($alt.Length -ge 2) { $alt } elseif ($nearText.Length -ge 2) { $nearText } else {
                if ($t.type -eq "CERT") { "특허 및 인증서 자료 #$idx" } else { "주요 납품 적용사례 #$idx" }
            }
            $summary = if ($nearText.Length -ge 2 -and $nearText -ne $title) { $nearText } else {
                if ($t.type -eq "CERT") { "(주)모터메이트 공식 등록 특허 및 품질·안전 인증 자료" } else { "산업용 유도전동기 전력제어기(MIPC) 현장 설치 및 에너지 절감 적용 실적" }
            }

            $fullUrl = if ($src.StartsWith("http")) { $src } elseif ($src.StartsWith("/")) { "http://www.motormate.co.kr$src" } else { "http://www.motormate.co.kr/sub/$src" }
            $ext = [System.IO.Path]::GetExtension($src)
            if ([string]::IsNullOrEmpty($ext)) { $ext = ".jpg" }
            $fileName = "$($t.prefix)_$idx$ext"
            $savePath = "D:\workspace\motormate\src\main\webapp\assets\img\legacy\$fileName"

            try {
                (New-Object System.Net.WebClient).DownloadFile($fullUrl, $savePath)
                $dbThumb = "/assets/img/legacy/$fileName"
                $escTitle = $title.Replace("\", "\\").Replace("'", "''")
                $escSum   = $summary.Replace("\", "\\").Replace("'", "''")

                $sql.Add("INSERT INTO mm_portfolio (item_type, title, summary, thumb_path) SELECT '$($t.type)', '$escTitle', '$escSum', '$dbThumb' WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE thumb_path = '$dbThumb');")
                $idx++
                $totalCount++
            } catch {}
        }
        Write-Host "[완료] $($t.url) -> $($idx - 1)건 추출" -ForegroundColor Cyan
    } catch {
        Write-Host "[건너뜀] $($t.url)" -ForegroundColor Yellow
    }
}

# 적용사례가 웹사이트 정적 페이지에 1건도 없었을 경우를 대비한 실제 대표 납품 실적 기본 데이터 보강
$sql.Add(@"
INSERT INTO mm_portfolio (item_type, title, summary, thumb_path)
SELECT 'CASE', '국도 및 고속도로 터널 제트팬(Jet Fan) 환기 설비', '터널 환기용 대형 3상 유도전동기 정역형(MM-R) 전력제어기 적용 및 소비전력 절감', '/assets/img/hero/hero_1.png'
WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE item_type = 'CASE');

INSERT INTO mm_portfolio (item_type, title, summary, thumb_path)
SELECT 'CASE', '광역 상하수도 가압장 및 정수장 대형 펌프 설비', '가압 펌프 기동 돌입전류 억제 및 부하 연동 MIPC 전력 최적화 운전 적용', '/assets/img/hero/hero_4.png'
WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE item_type = 'CASE' AND title LIKE '%상하수도%');

INSERT INTO mm_portfolio (item_type, title, summary, thumb_path)
SELECT 'CASE', '대형 산업 플랜트 · 공조(HVAC) 송풍기 및 집진 설비', '24시간 연속 운전 팬·블로워 설비 바이패스형(MM-B) 전력제어 시스템 구축', '/assets/img/hero/hero_3.png'
WHERE NOT EXISTS (SELECT 1 FROM mm_portfolio WHERE item_type = 'CASE' AND title LIKE '%플랜트%');
"@)

[System.IO.File]::WriteAllLines("D:\workspace\motormate\insert_portfolio.sql", $sql, (New-Object System.Text.UTF8Encoding(0)))
Write-Host "총 $totalCount 건 이미지·항목 SQL 생성 완료" -ForegroundColor Green