# Center align headers across inner pages
$root = "c:\Users\sriva\OneDrive\Desktop\september websites\Aerial_Silks_Circus_Arts_Studio"

# 1. instructors.html
$file = Join-Path $root "instructors.html"
$c = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
$c = [System.Text.RegularExpressions.Regex]::Replace(
    $c,
    '(?s)<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10">\s*<div class="container-fluid px-lg-5">\s*<div class="row align-items-center">.*?</div>\s*</div>\s*</div>\s*</section>',
    @'
<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10 text-center">
      <div class="container-fluid px-lg-5">
        <div class="row justify-content-center text-center">
          <div class="col-lg-8 text-center">
            <div class="eyebrow mx-auto">Faculty & Coaching</div>
            <h1 class="display-4 fw-bold mb-3 text-center">Our Instructor Team</h1>
            <p class="lead text-secondary-themed mb-0 mx-auto text-center" style="max-width: 680px;">
              Passionate aerial artists and circus coaches dedicated to helping you fly safely, build real physical strength, and unlock your unique artistic voice.
            </p>
          </div>
        </div>
      </div>
    </section>
'@
)
$c = $c -replace '<div class="filter-bar">', '<div class="filter-bar justify-content-center">'
[System.IO.File]::WriteAllText($file, $c, [System.Text.Encoding]::UTF8)
Write-Host "Centered instructors.html"

# 2. showcases.html
$file = Join-Path $root "showcases.html"
$c = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
$c = [System.Text.RegularExpressions.Regex]::Replace(
    $c,
    '(?s)<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10">\s*<div class="container-fluid px-lg-5">\s*<div class="row align-items-center">.*?</div>\s*</div>\s*</div>\s*</section>',
    @'
<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10 text-center">
      <div class="container-fluid px-lg-5">
        <div class="row justify-content-center text-center">
          <div class="col-lg-8 text-center">
            <div class="eyebrow mx-auto">Theatrical Productions</div>
            <h1 class="display-4 fw-bold mb-3 text-center">Showcase Archive</h1>
            <p class="lead text-secondary-themed mb-0 mx-auto text-center" style="max-width: 680px;">
              An image-first retrospective of Vertex studio showcases, ensemble collaborations, and student stage productions. Click any image to launch the high-resolution lightbox.
            </p>
          </div>
        </div>
      </div>
    </section>
'@
)
$c = $c -replace '<div class="filter-bar">', '<div class="filter-bar justify-content-center">'
[System.IO.File]::WriteAllText($file, $c, [System.Text.Encoding]::UTF8)
Write-Host "Centered showcases.html"

# 3. showcase-details.html
$file = Join-Path $root "showcase-details.html"
$c = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
$c = [System.Text.RegularExpressions.Regex]::Replace(
    $c,
    '(?s)<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10">\s*<div class="container-fluid px-lg-5">.*?</div>\s*</div>\s*</div>\s*</div>\s*</section>',
    @'
<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10 text-center">
      <div class="container-fluid px-lg-5">
        <nav aria-label="breadcrumb" class="mb-3 d-flex justify-content-center">
          <ol class="breadcrumb mb-0 small justify-content-center">
            <li class="breadcrumb-item"><a href="index.html" class="text-secondary-themed">Home</a></li>
            <li class="breadcrumb-item"><a href="showcases.html" class="text-secondary-themed">Showcases</a></li>
            <li class="breadcrumb-item active text-gold" aria-current="page">Lumière 2026</li>
          </ol>
        </nav>

        <div class="row justify-content-center text-center">
          <div class="col-lg-8 text-center">
            <div class="d-flex flex-wrap gap-2 mb-3 justify-content-center">
              <span class="badge bg-warning text-dark text-uppercase">Annual Production</span>
              <span class="badge bg-secondary text-uppercase">Winter 2026</span>
              <span class="badge bg-dark border border-secondary text-uppercase">Vertex Black Box Stage</span>
            </div>
            <h1 class="display-4 fw-bold mb-3 text-center">LUMIÈRE: Winter Solstice Showcase</h1>
            <p class="lead text-secondary-themed mb-4 mx-auto text-center" style="max-width: 680px;">
              An immersive 90-minute evening of multi-apparatus aerial choreography exploring light, shadow, and kinetic velocity amidst the darkest night of the year.
            </p>
            <div class="d-flex justify-content-center">
              <a href="showcases.html" class="btn-vertex btn-vertex-outline btn-vertex-sm">
                <i class="bi bi-arrow-left"></i> Back to Showcase Archive
              </a>
            </div>
          </div>
        </div>
      </div>
    </section>
'@
)
[System.IO.File]::WriteAllText($file, $c, [System.Text.Encoding]::UTF8)
Write-Host "Centered showcase-details.html"

# 4. studio.html
$file = Join-Path $root "studio.html"
$c = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
$c = [System.Text.RegularExpressions.Regex]::Replace(
    $c,
    '(?s)<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10">\s*<div class="container-fluid px-lg-5">\s*<div class="row align-items-center">.*?</div>\s*</div>\s*</div>\s*</section>',
    @'
<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10 text-center">
      <div class="container-fluid px-lg-5">
        <div class="row justify-content-center text-center">
          <div class="col-lg-8 text-center">
            <div class="eyebrow mx-auto">Studio Infrastructure</div>
            <h1 class="display-4 fw-bold mb-3 text-center">Engineered for Flight</h1>
            <p class="lead text-secondary-themed mb-4 mx-auto text-center" style="max-width: 680px;">
              A 5,000 sq ft industrial aerial facility boasting 24-foot clearance, rated steel rigging points, high-impact crash matting, and natural light.
            </p>
            <div class="d-flex justify-content-center">
              <a href="signup.html" class="btn-vertex btn-vertex-primary">
                <i class="bi bi-calendar2-check"></i> Book a Studio Class
              </a>
            </div>
          </div>
        </div>
      </div>
    </section>
'@
)
[System.IO.File]::WriteAllText($file, $c, [System.Text.Encoding]::UTF8)
Write-Host "Centered studio.html"

# 5. about.html
$file = Join-Path $root "about.html"
$c = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
$c = [System.Text.RegularExpressions.Regex]::Replace(
    $c,
    '(?s)<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10">\s*<div class="container-fluid px-lg-5">\s*<div class="row align-items-center">.*?</div>\s*</div>\s*</div>\s*</section>',
    @'
<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10 text-center">
      <div class="container-fluid px-lg-5">
        <div class="row justify-content-center text-center">
          <div class="col-lg-8 text-center">
            <div class="eyebrow mx-auto">Our Story & Mission</div>
            <h1 class="display-4 fw-bold mb-3 text-center">Defy Gravity. Find Your Movement.</h1>
            <p class="lead text-secondary-themed mb-0 mx-auto text-center" style="max-width: 680px;">
              Vertex Aerial Arts was established to bridge the gap between rigorous circus technical training and an empowering, supportive community for adult learners and performance artists.
            </p>
          </div>
        </div>
      </div>
    </section>
'@
)
[System.IO.File]::WriteAllText($file, $c, [System.Text.Encoding]::UTF8)
Write-Host "Centered about.html"

# 6. contact.html
$file = Join-Path $root "contact.html"
$c = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
$c = [System.Text.RegularExpressions.Regex]::Replace(
    $c,
    '(?s)<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10">\s*<div class="container-fluid px-lg-5">\s*<div class="row align-items-center">.*?</div>\s*</div>\s*</div>\s*</section>',
    @'
<section class="section-padding-sm section-darker border-bottom border-secondary border-opacity-10 text-center">
      <div class="container-fluid px-lg-5">
        <div class="row justify-content-center text-center">
          <div class="col-lg-8 text-center">
            <div class="eyebrow mx-auto">Connect With Vertex</div>
            <h1 class="display-4 fw-bold mb-3 text-center">Contact & Studio Enquiries</h1>
            <p class="lead text-secondary-themed mb-0 mx-auto text-center" style="max-width: 680px;">
              Have a question about class placements, rigging standards, private training, or performance workshops? Our front desk team is here to assist.
            </p>
          </div>
        </div>
      </div>
    </section>
'@
)
[System.IO.File]::WriteAllText($file, $c, [System.Text.Encoding]::UTF8)
Write-Host "Centered contact.html"

# 7. Discipline pages: center left text column in hero
$disciplinePages = @(
    "aerial-silks.html",
    "aerial-hoop.html",
    "aerial-hammock.html",
    "trapeze.html",
    "circus-fundamentals.html",
    "conditioning.html"
)

foreach ($dp in $disciplinePages) {
    $file = Join-Path $root $dp
    $c = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
    
    # Update col-lg-6 left to center
    $c = [System.Text.RegularExpressions.Regex]::Replace(
        $c,
        '<div class="col-lg-6">\s*<div class="eyebrow">Discipline Profile</div>',
        '<div class="col-lg-6 text-center">' + "`r`n            " + '<div class="eyebrow mx-auto">Discipline Profile</div>'
    )
    $c = [System.Text.RegularExpressions.Regex]::Replace(
        $c,
        '<p class="lead text-secondary-themed mb-4">',
        '<p class="lead text-secondary-themed mb-4 mx-auto text-center" style="max-width: 520px;">'
    )
    $c = [System.Text.RegularExpressions.Regex]::Replace(
        $c,
        '<div class="d-flex flex-wrap gap-3">',
        '<div class="d-flex flex-wrap gap-3 justify-content-center">'
    )
    [System.IO.File]::WriteAllText($file, $c, [System.Text.Encoding]::UTF8)
    Write-Host "Centered $dp"
}

# 8. instructor-details.html
$file = Join-Path $root "instructor-details.html"
$c = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)
$c = $c -replace '<nav aria-label="breadcrumb" class="mb-3">', '<nav aria-label="breadcrumb" class="mb-3 d-flex justify-content-center">'
$c = $c -replace '<ol class="breadcrumb mb-0 small">', '<ol class="breadcrumb mb-0 small justify-content-center">'
$c = [System.Text.RegularExpressions.Regex]::Replace(
    $c,
    '<div class="col-lg-8">\s*<div class="eyebrow">Faculty Spotlight</div>',
    '<div class="col-lg-8 text-center">' + "`r`n            " + '<div class="eyebrow mx-auto">Faculty Spotlight</div>'
)
$c = [System.Text.RegularExpressions.Regex]::Replace(
    $c,
    '<div class="d-flex flex-wrap gap-3">\s*<button class="btn-vertex btn-vertex-primary"',
    '<div class="d-flex flex-wrap gap-3 justify-content-center">' + "`r`n              " + '<button class="btn-vertex btn-vertex-primary"'
)
[System.IO.File]::WriteAllText($file, $c, [System.Text.Encoding]::UTF8)
Write-Host "Centered instructor-details.html"
