# 1. API üzerinden iş başlatma (JOB_ID değerini dönen yanıta göre güncelle)
$body = @{
    name     = "Kirkpinar Cafe Research"
    keywords = @(
        "cafes in Kirkpinar Sapanca Sakarya Turkey",
        "coffee shops in Kirkpinar Sapanca Sakarya Turkey"
    )
    lang     = "tr"
    zoom     = 15
    depth    = 1
    max_time = 300
} | ConvertTo-Json -Depth 5

Invoke-RestMethod -Uri "http://localhost:8080/api/v1/jobs" -Method Post -Body $body -ContentType "application/json"

# 2. Tamamlanan işin CSV çıktısını indirme
# Invoke-WebRequest -Uri "http://localhost:8080/api/v1/jobs/JOB_ID/download" -OutFile "kirkpinar-cafes.csv"

# 3. CSV verisini PowerShell ile analiz etme
$data = Import-Csv "C:\google-maps-scraper-kit\kirkpinar-cafes.csv"
$data | Group-Object category | Select-Object Name, Count
$data | Sort-Object { [double]$_.review_rating } -Descending | Select-Object -First 10 title, review_rating
