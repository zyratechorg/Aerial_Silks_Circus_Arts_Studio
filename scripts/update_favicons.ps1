$root = "c:\Users\sriva\OneDrive\Desktop\september websites\Aerial_Silks_Circus_Arts_Studio"

$faviconDataUri = "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32' width='32' height='32'%3E%3Cdefs%3E%3ClinearGradient id='g' x1='0%25' y1='0%25' x2='100%25' y2='100%25'%3E%3Cstop offset='0%25' stop-color='%23ad1743'/%3E%3Cstop offset='100%25' stop-color='%234f1542'/%3E%3C/linearGradient%3E%3C/defs%3E%3Crect width='32' height='32' rx='6' fill='url(%23g)'/%3E%3Cg transform='translate(6,6) scale(1.25)' fill='%23ffffff'%3E%3Cpath d='M8.065 2.016A.13.13 0 0 0 8.002 2v11.983l6.856.017a.12.12 0 0 0 .066-.017.2.2 0 0 0 .054-.06.18.18 0 0 0-.002-.183L8.12 2.073a.15.15 0 0 0-.054-.057zm-1.043-.45a1.13 1.13 0 0 1 1.96 0l6.856 11.667c.458.778-.091 1.767-.98 1.767H1.146c-.889 0-1.437-.99-.98-1.767z'/%3E%3C/g%3E%3C/svg%3E"

$faviconTag = "  <!-- Favicon -->`r`n  <link rel=`"icon`" type=`"image/svg+xml`" href=`"$faviconDataUri`">"

$htmlFiles = Get-ChildItem -Path $root -Filter "*.html"

foreach ($file in $htmlFiles) {
    $content = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
    
    $pattern = '(?s)(\s*<!-- Favicon -->)?\s*<link rel="icon"[^>]*href="[^"]*"[^>]*>'
    if ($content -match $pattern) {
        $content = [System.Text.RegularExpressions.Regex]::Replace($content, $pattern, "`r`n$faviconTag")
        [System.IO.File]::WriteAllText($file.FullName, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Updated $($file.Name)"
    } else {
        Write-Host "No favicon pattern matched in $($file.Name)"
    }
}

# Also update documentation/index.html
$docFile = Join-Path $root "documentation\index.html"
if (Test-Path $docFile) {
    $docContent = [System.IO.File]::ReadAllText($docFile, [System.Text.Encoding]::UTF8)
    if ($docContent -notmatch '<link rel="icon"') {
        $docContent = [System.Text.RegularExpressions.Regex]::Replace($docContent, '(</title>)', "`$1`r`n$faviconTag")
        [System.IO.File]::WriteAllText($docFile, $docContent, [System.Text.Encoding]::UTF8)
        Write-Host "Updated documentation/index.html (inserted)"
    } else {
        $pattern = '(?s)(\s*<!-- Favicon -->)?\s*<link rel="icon"[^>]*href="[^"]*"[^>]*>'
        $docContent = [System.Text.RegularExpressions.Regex]::Replace($docContent, $pattern, "`r`n$faviconTag")
        [System.IO.File]::WriteAllText($docFile, $docContent, [System.Text.Encoding]::UTF8)
        Write-Host "Updated documentation/index.html (replaced)"
    }
}
