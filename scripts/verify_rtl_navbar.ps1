# Comprehensive verification of User Requests
$root = "c:\Users\sriva\OneDrive\Desktop\september websites\Aerial_Silks_Circus_Arts_Studio"
$htmlFiles = Get-ChildItem -Path $root -Filter "*.html" -Recurse

$errors = 0
$warnings = 0

Write-Host "=== VERIFYING NAVBAR & RTL REQUIREMENTS ===" -ForegroundColor Cyan

foreach ($file in $htmlFiles) {
    $rel = $file.FullName.Substring($root.Length + 1)
    $content = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)

    # 1. Check RTL button exists
    if ($content -notmatch 'btn-rtl-toggle') {
        Write-Host "[$rel] FAIL: Missing .btn-rtl-toggle" -ForegroundColor Red
        $errors++
    } else {
        # Check that RTL button has ONLY "RTL" text inside
        $rtlMatches = [System.Text.RegularExpressions.Regex]::Matches($content, '<button[^>]*class="[^"]*btn-rtl-toggle[^"]*"[^>]*>(.*?)</button>')
        foreach ($m in $rtlMatches) {
            $inner = $m.Groups[1].Value.Trim()
            if ($inner -ne "RTL") {
                Write-Host "[$rel] FAIL: .btn-rtl-toggle contains '$inner' instead of strictly 'RTL'" -ForegroundColor Red
                $errors++
            }
        }
    }

    # 2. Check no Classes dropdown in navbar
    if ($content -match '(?s)<li class="nav-item dropdown">\s*<a class="nav-link nav-link-vertex dropdown-toggle[^"]*"\s+href="#"\s+role="button"\s+data-bs-toggle="dropdown"[^>]*>\s*Classes') {
        Write-Host "[$rel] FAIL: Classes dropdown still exists in desktop nav" -ForegroundColor Red
        $errors++
    }

    # 3. Check no Login in main desktop navbar actions
    if ($content -match '<div class="d-none d-lg-flex align-items-center gap-[23]">\s*(?:(?!</div>).)*?<a href="login\.html"') {
        Write-Host "[$rel] FAIL: Login still exists in desktop navbar actions" -ForegroundColor Red
        $errors++
    }

    # 4. Check no "Book a Class" in main desktop navbar actions
    if ($content -match '<div class="d-none d-lg-flex align-items-center gap-[23]">\s*(?:(?!</div>).)*?Book a Class') {
        Write-Host "[$rel] FAIL: 'Book a Class' still exists in desktop navbar actions" -ForegroundColor Red
        $errors++
    }

    # 5. Check Sign Up button exists in main desktop navbar actions
    if ($content -match '<div class="d-none d-lg-flex align-items-center gap-2">') {
        if ($content -notmatch '(?s)<div class="d-none d-lg-flex align-items-center gap-2">.*?<a href="signup\.html" class="btn-vertex btn-vertex-primary[^"]*">Sign Up</a>') {
            Write-Host "[$rel] FAIL: Sign Up button not found in desktop navbar actions" -ForegroundColor Red
            $errors++
        }
    }

    # 6. Check RTL css is included
    if ($content -notmatch 'assets/css/rtl\.css') {
        Write-Host "[$rel] WARNING: rtl.css not found" -ForegroundColor Yellow
        $warnings++
    }

    # 7. Check dir attribute or instant script
    if ($content -notmatch 'dir="ltr"' -and $content -notmatch "localStorage.getItem\('vertex-direction'\)") {
        Write-Host "[$rel] WARNING: No dir attribute or instant direction script" -ForegroundColor Yellow
        $warnings++
    }
}

Write-Host "`n=== SUMMARY ===" -ForegroundColor Cyan
Write-Host "Files Checked: $($htmlFiles.Count)"
Write-Host "Errors: $errors" -ForegroundColor $(if ($errors -eq 0) { "Green" } else { "Red" })
Write-Host "Warnings: $warnings" -ForegroundColor $(if ($warnings -eq 0) { "Green" } else { "Yellow" })

if ($errors -eq 0) {
    Write-Host "ALL REQUIREMENTS VERIFIED AND PASSED!" -ForegroundColor Green
}
