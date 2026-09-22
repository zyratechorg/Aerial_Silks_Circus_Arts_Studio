$pages = @(
    "index.html",
    "home-2.html",
    "classes.html",
    "class-details.html",
    "aerial-silks.html",
    "aerial-hoop.html",
    "aerial-hammock.html",
    "trapeze.html",
    "circus-fundamentals.html",
    "conditioning.html",
    "instructors.html",
    "instructor-details.html",
    "showcases.html",
    "showcase-details.html",
    "studio.html",
    "about.html",
    "contact.html",
    "dashboard.html",
    "login.html",
    "signup.html",
    "forgot-password.html",
    "404.html",
    "coming-soon.html",
    "documentation\index.html",
    "README.md"
)

Write-Host "=== VERIFYING PAGES EXISTENCE ===" -ForegroundColor Cyan
$missingPages = 0
foreach ($p in $pages) {
    if (Test-Path $p) {
        $len = (Get-Item $p).Length
        Write-Host "[OK] $p ($len bytes)" -ForegroundColor Green
    } else {
        Write-Host "[MISSING] $p" -ForegroundColor Red
        $missingPages++
    }
}

Write-Host "`n=== CHECKING ALL HTML LINKS & IMAGES ===" -ForegroundColor Cyan
$brokenLinks = 0
$brokenImages = 0

$htmlFiles = Get-ChildItem -Recurse -Filter "*.html" | Where-Object { $_.FullName -notmatch "node_modules" }

foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw
    $dir = $file.DirectoryName

    # Check href links
    $hrefMatches = [regex]::Matches($content, 'href=["'']([^"'':#]+)["'']')
    foreach ($m in $hrefMatches) {
        $target = $m.Groups[1].Value
        if ($target -notmatch '^mailto:' -and $target -notmatch '^tel:' -and $target -notmatch '^http') {
            $resolved = Join-Path $dir $target
            if (!(Test-Path $resolved)) {
                Write-Host "[BROKEN LINK] in $($file.Name): $target" -ForegroundColor Red
                $brokenLinks++
            }
        }
    }

    # Check img src
    $srcMatches = [regex]::Matches($content, 'src=["'']([^"'':#]+)["'']')
    foreach ($m in $srcMatches) {
        $target = $m.Groups[1].Value
        if ($target -notmatch '^data:' -and $target -notmatch '^http') {
            $resolved = Join-Path $dir $target
            if (!(Test-Path $resolved)) {
                Write-Host "[BROKEN IMG] in $($file.Name): $target" -ForegroundColor Red
                $brokenImages++
            }
        }
    }
}

Write-Host "`n=== SUMMARY ===" -ForegroundColor Cyan
Write-Host "Missing Pages: $missingPages"
Write-Host "Broken Internal Links: $brokenLinks"
Write-Host "Broken Local Images: $brokenImages"

if ($missingPages -eq 0 -and $brokenLinks -eq 0 -and $brokenImages -eq 0) {
    Write-Host "`nALL CHECKS PASSED PERFECTLY! 100% INTEGRITY." -ForegroundColor Green
} else {
    Write-Host "`nISSUES DETECTED. PLEASE REVIEW." -ForegroundColor Yellow
}
