# Add Dashboard menu item in navbar beside Contact menu across all pages
$root = "c:\Users\sriva\OneDrive\Desktop\september websites\Aerial_Silks_Circus_Arts_Studio"
$htmlFiles = Get-ChildItem -Path $root -Filter "*.html" -Recurse

foreach ($file in $htmlFiles) {
    if ($file.Name -eq "dashboard.html") { continue }
    $content = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)

    # 1. Desktop Nav: add Dashboard right after Contact if not already present
    if ($content -notmatch 'href="dashboard\.html"') {
        # Check desktop nav contact link
        $content = [System.Text.RegularExpressions.Regex]::Replace(
            $content,
            '(<li class="nav-item"><a class="nav-link nav-link-vertex[^"]*" href="contact\.html">Contact</a></li>)',
            "`$1`r`n            <li class=`"nav-item`"><a class=`"nav-link nav-link-vertex`" href=`"dashboard.html`">Dashboard</a></li>"
        )

        # Check mobile offcanvas contact link
        $content = [System.Text.RegularExpressions.Regex]::Replace(
            $content,
            '(<a class="mobile-nav-link[^"]*" href="contact\.html">Contact[^<]*</a>)',
            "`$1`r`n          <a class=`"mobile-nav-link`" href=`"dashboard.html`">Dashboard</a>"
        )

        [System.IO.File]::WriteAllText($file.FullName, $content, [System.Text.Encoding]::UTF8)
        Write-Host "Added Dashboard link to $($file.Name)"
    }
}
