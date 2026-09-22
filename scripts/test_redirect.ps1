$r1 = "https://vertexaisearch.cloud.google.com/grounding-api-redirect/AUZIYQGUyq7ZtjBtTwRmtnMhvrxtT7e8rcsl9Dgk3AswSiFyB6EkuX82CFy6Kr3Ld2bzKqNbMZw1wTFOP9A90RODqOB70ByeejW9q-xdKtlLomH9KLvHmrZXLr0dLndAWYFNFdedh5SsuINH6BsxpmZYY-d_FiRkJCk7OzGoiGgyMXncv4A8ZUJXBWpnWzM="
$r2 = "https://vertexaisearch.cloud.google.com/grounding-api-redirect/AUZIYQEkzhqIs9OstDYQ00mlupmSCLcqK0wu8AEZ47J8McFMdxdcBdOXN00Sp0-3ps5YvFZFobSSEYrXs4djnsGHHoYYfNIAT8c9gCZGNd6uPtGmVDqbmvfw6BfcsDQ5sJrIZFyu8lwC8iieVPjo2oqXlwWD8wXRuKPkqrrmT9yfy5hLMY2N"
$r3 = "https://vertexaisearch.cloud.google.com/grounding-api-redirect/AUZIYQFewQeLIgKSpLqJOCxSU2W0TA1CU6qbaYRS31qsvAQM8W3SNOVb-kfG5wMwDrbDd-xj4WMh2Z144uWQI3_osoMdclHB0ZwkJbnQeqwfzerylKm5TtRo4wf4GUdyHd1jhZauXOif0ggzcwvXVk-Z47rWFfyAyEg2UQT7_RpaDUpUlcNA5qT7M_vjg6v8CMxOIJLHhBzpHPaV69fDWw=="

foreach ($url in @($r1, $r2, $r3)) {
    $headers = curl.exe -s -I $url
    $headers | Select-String "location:"
}
