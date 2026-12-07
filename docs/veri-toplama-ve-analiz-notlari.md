# Kırkpınar (Sapanca) İşletme Verilerinin Toplanması ve PowerShell Analizi

## 1. Kurulum ve Çalıştırma
`Mahanaicoach/google-maps-scraper-kit` deposu Git ile klonlanmış ve Docker Compose ile servisler başlatılmıştır (`docker compose up -d`, `docker compose ps`). API dokümantasyonuna `http://localhost:8080/api/docs` üzerinden erişilmiştir.

## 2. API İsteği ve CSV Çıktısı
PowerShell üzerinden `http://localhost:8080/api/v1/jobs` uç noktasına `POST` isteği gönderilmiştir:
- **İş Adı:** `Kirkpinar Cafe Research`
- **Anahtar Kelimeler:** `"cafes in Kirkpinar Sapanca Sakarya Turkey"`, `"coffee shops in Kirkpinar Sapanca Sakarya Turkey"`
- **Parametreler:** `lang = "tr"`, `zoom = 15`, `depth = 1`, `max_time = 300`

İş tamamlandıktan sonra sonuçlar `/api/v1/jobs/JOB_ID/download` üzerinden `kirkpinar-cafes.csv` dosyasına kaydedilmiştir.

## 3. Analiz Sonuçları
`Import-Csv` ile yüklenen `kirkpinar-cafes.csv` verisi üzerinde `Group-Object category` ve `Sort-Object { [double]$_.review_rating } -Descending` işlemleri uygulanmıştır:
- **22** kayıt ve **21** farklı adres elde edilmiştir.
- Ortalama puan **4.46 / 5** olarak hesaplanmıştır.
- Kategori dağılımı: **10** Kahve Dükkânı, **5** Kafe, **5** Restoran ve **2** Diğer (Türk Restoranı & Pastane).
