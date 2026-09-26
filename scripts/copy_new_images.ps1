$brainDir = "C:\Users\sriva\.gemini\antigravity-ide\brain\acf9f02a-e5e9-47e5-8b9a-4980451b81cf"
$assetsDir = "c:\Users\sriva\OneDrive\Desktop\september websites\Aerial_Silks_Circus_Arts_Studio\assets\images"

New-Item -ItemType Directory -Force -Path (Join-Path $assetsDir "classes") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $assetsDir "editorial") | Out-Null

Copy-Item (Get-ChildItem "$brainDir\silks_foundations_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "aerial-silks\silks-foundations.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\silks_sequences_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "aerial-silks\silks-sequences.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\silks_advanced_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "aerial-silks\silks-advanced.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\private_coaching_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "classes\private-coaching.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\drops_masterclass_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "classes\drops-masterclass.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\choreography_lab_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "classes\choreography-lab.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\silks_editorial_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "editorial\silks-editorial.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\hammock_editorial_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "editorial\hammock-editorial.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\trapeze_editorial_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "editorial\trapeze-editorial.jpg") -Force
Copy-Item (Get-ChildItem "$brainDir\circus_editorial_*.jpg" | Select-Object -Last 1).FullName (Join-Path $assetsDir "editorial\circus-editorial.jpg") -Force

Write-Host "All assets copied successfully."
