$brain = 'C:\Users\sriva\.gemini\antigravity-ide\brain\a34956b0-e2f2-494e-82d0-9d0d8b0b9158'
Copy-Item (Get-ChildItem $brain -Filter 'aerial_hoop_lyra*.jpg').FullName 'assets\images\aerial-hoop\hoop-hero.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'aerial_hoop_lyra*.jpg').FullName 'assets\images\aerial-hoop\lyra-pose.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'aerial_hammock*.jpg').FullName 'assets\images\hammock\hammock-hero.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'trapeze_circus*.jpg').FullName 'assets\images\trapeze\trapeze-hero.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'circus_fundamentals*.jpg').FullName 'assets\images\circus\circus-hero.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'aerial_conditioning*.jpg').FullName 'assets\images\circus\conditioning-hero.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'studio_interior*.jpg').FullName 'assets\images\studio\studio-main.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'showcase_stage*.jpg').FullName 'assets\images\showcases\showcase-main.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'instructor_elena*.jpg').FullName 'assets\images\instructors\elena-vance.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'instructor_marcus*.jpg').FullName 'assets\images\instructors\marcus-chen.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'instructor_soraya*.jpg').FullName 'assets\images\instructors\soraya-ray.jpg' -Force
Copy-Item (Get-ChildItem $brain -Filter 'instructor_julian*.jpg').FullName 'assets\images\instructors\julian-rivera.jpg' -Force

Copy-Item 'assets\images\hero\hero-aerial-silks.jpg' 'assets\images\gallery\gallery-1.jpg' -Force
Copy-Item 'assets\images\aerial-hoop\hoop-hero.jpg' 'assets\images\gallery\gallery-2.jpg' -Force
Copy-Item 'assets\images\hammock\hammock-hero.jpg' 'assets\images\gallery\gallery-3.jpg' -Force
Copy-Item 'assets\images\trapeze\trapeze-hero.jpg' 'assets\images\gallery\gallery-4.jpg' -Force
Copy-Item 'assets\images\circus\circus-hero.jpg' 'assets\images\gallery\gallery-5.jpg' -Force
Copy-Item 'assets\images\studio\studio-main.jpg' 'assets\images\gallery\gallery-6.jpg' -Force
Copy-Item 'assets\images\showcases\showcase-main.jpg' 'assets\images\showcases\showcase-lumiere.jpg' -Force
Copy-Item 'assets\images\showcases\showcase-main.jpg' 'assets\images\showcases\showcase-solstice.jpg' -Force
Copy-Item 'assets\images\hero\hero-aerial-silks.jpg' 'assets\images\showcases\showcase-nocturne.jpg' -Force
Copy-Item 'assets\images\aerial-hoop\hoop-hero.jpg' 'assets\images\showcases\showcase-gravity.jpg' -Force

Get-ChildItem -Recurse assets\images | Where-Object { !$_.PSIsContainer } | Select-Object Name, Length
