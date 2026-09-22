$headers = @{ "User-Agent" = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" }
$queries = @("aerial silks", "aerial hoop", "aerialist", "trapeze circus", "circus acrobat", "aerial silks performer")

foreach ($q in $queries) {
    Write-Host "Searching: $q"
    $url = "https://unsplash.com/napi/search/photos?query=" + [System.Uri]::EscapeDataString($q) + "&per_page=5"
    try {
        $res = Invoke-RestMethod -Uri $url -Headers $headers -TimeoutSec 10
        foreach ($item in $res.results) {
            Write-Host "$($item.id) | $($item.alt_description) | $($item.urls.regular)"
        }
    } catch {
        Write-Host "Error fetching $q : $_"
    }
}
