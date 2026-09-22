$html = curl.exe -s -L "https://unsplash.com/s/photos/aerial-silks"
$m = [regex]::Matches($html, "https://images.unsplash.com/photo-[0-9a-zA-Z-]+")
$urls = @()
foreach ($item in $m) {
    if ($item.Value -notmatch "profile") {
        $urls += $item.Value
    }
}
$urls | Select-Object -Unique | Select-Object -First 15
