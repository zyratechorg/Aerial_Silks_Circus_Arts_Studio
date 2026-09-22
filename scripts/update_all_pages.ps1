# Update all pages with RTL support, navbar refactor, and centered hero sections
$root = "c:\Users\sriva\OneDrive\Desktop\september websites\Aerial_Silks_Circus_Arts_Studio"

$mainNavPages = @(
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
    "contact.html"
)

$standalonePages = @(
    "login.html",
    "signup.html",
    "forgot-password.html",
    "404.html",
    "coming-soon.html"
)

# Process Main Nav Pages
foreach ($page in $mainNavPages) {
    $filePath = Join-Path $root $page
    if (-not (Test-Path $filePath)) { continue }
    $content = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)

    # 1. Add dir="ltr" if not present
    $content = $content.Replace('<html lang="en" data-bs-theme="dark">', '<html lang="en" data-bs-theme="dark" dir="ltr">')

    # 2. Add immediate direction script before favicon/vendor css
    $headScript = @'
  <!-- Immediate Direction & Theme Script to prevent flash -->
  <script>
    (function() {
      const theme = localStorage.getItem('vertex-theme') || 'dark';
      document.documentElement.setAttribute('data-bs-theme', theme);
      const dir = localStorage.getItem('vertex-direction') || 'ltr';
      document.documentElement.setAttribute('dir', dir);
    })();
  </script>
'@

    if ($content -notmatch 'vertex-direction') {
        $content = [System.Text.RegularExpressions.Regex]::Replace($content, '(<link rel="icon"[^>]*>)', "$headScript`r`n`r`n  `$1")
    }

    # 3. Add id="bootstrapCss", dynamic swap script, and rtl.css
    $bootstrapBlock = @'
  <link id="bootstrapCss" rel="stylesheet" href="assets/css/bootstrap.min.css">
  <script>
    if (localStorage.getItem('vertex-direction') === 'rtl') {
      document.getElementById('bootstrapCss').setAttribute('href', 'assets/css/bootstrap.rtl.min.css');
    }
  </script>
  <link rel="stylesheet" href="assets/css/bootstrap-icons.min.css">
  
  <!-- Master Stylesheet & RTL -->
  <link rel="stylesheet" href="assets/css/style.css">
  <link rel="stylesheet" href="assets/css/rtl.css">
'@

    $content = [System.Text.RegularExpressions.Regex]::Replace($content, '\s*<link rel="stylesheet" href="assets/css/bootstrap\.min\.css">\s*<link rel="stylesheet" href="assets/css/bootstrap-icons\.min\.css">\s*<!-- Master Stylesheet -->\s*<link rel="stylesheet" href="assets/css/style\.css">', "`r`n$bootstrapBlock")
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, '\s*<link rel="stylesheet" href="assets/css/bootstrap\.min\.css">\s*<link rel="stylesheet" href="assets/css/bootstrap-icons\.min\.css">\s*<link rel="stylesheet" href="assets/css/style\.css">', "`r`n$bootstrapBlock")

    # 4. Mobile controls in navbar: Add RTL button if not present
    if ($content -notmatch 'class="btn-rtl-toggle"') {
        $content = [System.Text.RegularExpressions.Regex]::Replace(
            $content,
            '(<div class="d-flex align-items-center gap-2 d-lg-none">)\s*(<button class="btn-theme-toggle")',
            "`$1`r`n          <button class=`"btn-rtl-toggle`" type=`"button`" aria-label=`"Toggle RTL`" title=`"Toggle RTL`">RTL</button>`r`n          `$2"
        )
    }

    # 5. Desktop Navigation: Replace Classes dropdown
    $isActive = if ($page -eq "classes.html") { " active" } else { "" }
    $classesReplacement = "<li class=`"nav-item`"><a class=`"nav-link nav-link-vertex$isActive`" href=`"classes.html`">Classes</a></li>"

    $dropdownPattern = '(?s)<li class="nav-item dropdown">\s*<a class="nav-link nav-link-vertex dropdown-toggle[^"]*"\s+href="#"\s+role="button"\s+data-bs-toggle="dropdown"[^>]*>\s*Classes\s*<i class="bi bi-chevron-down small ms-1"></i>\s*</a>\s*<ul class="dropdown-menu dropdown-menu-vertex">.*?</ul>\s*</li>'
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $dropdownPattern, $classesReplacement)

    # 6. Desktop Right Utilities: RTL button, theme button, Sign Up button only
    $desktopRightPattern = '(?s)<div class="d-none d-lg-flex align-items-center gap-3">\s*<button class="btn-theme-toggle".*?</div>'
    $desktopRightReplacement = @'
<div class="d-none d-lg-flex align-items-center gap-2">
          <button class="btn-rtl-toggle" type="button" aria-label="Toggle RTL" title="Toggle RTL">RTL</button>
          <button class="btn-theme-toggle" type="button" aria-label="Toggle Theme">
            <i class="bi bi-sun"></i>
          </button>
          <a href="signup.html" class="btn-vertex btn-vertex-primary btn-vertex-sm">Sign Up</a>
        </div>
'@
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $desktopRightPattern, $desktopRightReplacement)

    # 7. Mobile Offcanvas: Replace Classes accordion
    $mobIsActive = if ($page -eq "classes.html") { " active" } else { "" }
    $mobClassesReplacement = "<a class=`"mobile-nav-link$mobIsActive`" href=`"classes.html`">Classes</a>"
    $mobAccordionPattern = '(?s)<div class="border-bottom border-secondary border-opacity-10 py-2">\s*<div class="d-flex justify-content-between align-items-center"[^>]*>\s*<span class="mobile-nav-link border-0 p-0[^"]*">Classes</span>.*?</ul>\s*</div>\s*</div>'
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $mobAccordionPattern, $mobClassesReplacement)

    # 8. Mobile Offcanvas Footer: Replace Login + Book with Sign Up button only
    $mobFooterPattern = '(?s)<div class="pt-4 border-top border-secondary border-opacity-10">\s*<div class="d-flex gap-2 mb-3">.*?</div>\s*<button class="btn-vertex btn-vertex-primary w-100".*?</button>\s*</div>'
    $mobFooterReplacement = @'
<div class="pt-4 border-top border-secondary border-opacity-10">
        <a href="signup.html" class="btn-vertex btn-vertex-primary w-100 text-center">Sign Up</a>
      </div>
'@
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, $mobFooterPattern, $mobFooterReplacement)

    [System.IO.File]::WriteAllText($filePath, $content, [System.Text.Encoding]::UTF8)
    Write-Host "Updated navbar & head in $page"
}

# Process Standalone Pages
foreach ($spage in $standalonePages) {
    $filePath = Join-Path $root $spage
    if (-not (Test-Path $filePath)) { continue }
    $content = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)

    $content = $content.Replace('<html lang="en" data-bs-theme="dark">', '<html lang="en" data-bs-theme="dark" dir="ltr">')

    $headScript = @'
  <!-- Immediate Direction & Theme Script to prevent flash -->
  <script>
    (function() {
      const theme = localStorage.getItem('vertex-theme') || 'dark';
      document.documentElement.setAttribute('data-bs-theme', theme);
      const dir = localStorage.getItem('vertex-direction') || 'ltr';
      document.documentElement.setAttribute('dir', dir);
    })();
  </script>
'@

    if ($content -notmatch 'vertex-direction') {
        $content = [System.Text.RegularExpressions.Regex]::Replace($content, '(<link rel="icon"[^>]*>)', "$headScript`r`n`r`n  `$1")
    }

    $bootstrapBlock = @'
  <link id="bootstrapCss" rel="stylesheet" href="assets/css/bootstrap.min.css">
  <script>
    if (localStorage.getItem('vertex-direction') === 'rtl') {
      document.getElementById('bootstrapCss').setAttribute('href', 'assets/css/bootstrap.rtl.min.css');
    }
  </script>
  <link rel="stylesheet" href="assets/css/bootstrap-icons.min.css">
  
  <!-- Master Stylesheet & RTL -->
  <link rel="stylesheet" href="assets/css/style.css">
  <link rel="stylesheet" href="assets/css/rtl.css">
'@

    $content = [System.Text.RegularExpressions.Regex]::Replace($content, '\s*<link rel="stylesheet" href="assets/css/bootstrap\.min\.css">\s*<link rel="stylesheet" href="assets/css/bootstrap-icons\.min\.css">\s*<link rel="stylesheet" href="assets/css/style\.css">', "`r`n$bootstrapBlock")

    # Add RTL button in header next to theme toggle
    if ($content -notmatch 'class="btn-rtl-toggle"') {
        $content = [System.Text.RegularExpressions.Regex]::Replace(
            $content,
            '(<div class="d-flex align-items-center gap-[23]">\s*)(<button class="btn-theme-toggle")',
            "`$1<button class=`"btn-rtl-toggle`" type=`"button`" aria-label=`"Toggle RTL`" title=`"Toggle RTL`">RTL</button>`r`n        `$2"
        )
    }

    [System.IO.File]::WriteAllText($filePath, $content, [System.Text.Encoding]::UTF8)
    Write-Host "Updated standalone page $spage"
}

# Update documentation/index.html
$docPath = Join-Path $root "documentation\index.html"
if (Test-Path $docPath) {
    $content = [System.IO.File]::ReadAllText($docPath, [System.Text.Encoding]::UTF8)
    $content = $content.Replace('<html lang="en" data-bs-theme="dark">', '<html lang="en" data-bs-theme="dark" dir="ltr">')
    if ($content -notmatch 'class="btn-rtl-toggle"') {
        $content = [System.Text.RegularExpressions.Regex]::Replace(
            $content,
            '(<button class="btn-theme-toggle")',
            '<button class="btn-rtl-toggle me-2" type="button" aria-label="Toggle RTL" title="Toggle RTL">RTL</button>$1'
        )
    }
    if ($content -notmatch 'rtl\.css') {
        $content = [System.Text.RegularExpressions.Regex]::Replace(
            $content,
            '(<link rel="stylesheet" href="\.\./assets/css/style\.css">)',
            "`$1`r`n  <link rel=`"stylesheet`" href=`"../assets/css/rtl.css`">"
        )
    }
    [System.IO.File]::WriteAllText($docPath, $content, [System.Text.Encoding]::UTF8)
    Write-Host "Updated documentation/index.html"
}
