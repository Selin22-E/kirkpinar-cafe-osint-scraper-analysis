# Google Maps Scraper Kit ile Kırkpınar (Sapanca) Kafe ve İşletme Verilerinin Analizi

Bu depo; **Git**, **Docker** ve **PowerShell** kullanılarak `Mahanaicoach/google-maps-scraper-kit` aracının çalıştırılmasını, **Sakarya'nın Sapanca ilçesi Kırkpınar** bölgesi için kafe ve kahve dükkânı verilerinin API üzerinden toplanıp `kirkpinar-cafes.csv` dosyasına aktarılmasını ve PowerShell ile analiz edilmesini kapsayan çalışmayı içerir.

> **Veri Kısıtı Notu:** Elde edilen veriler arama motoru/API sonuçları ile sınırlıdır; Kırkpınar bölgesindeki tüm işletmeleri kapsama garantisi bulunmamaktadır.

---

## Öne Çıkan Bulgular

- **Toplam Kayıt:** `22` işletme kaydı
- **Farklı Adres Sayısı:** `21`
- **Ortalama Puan:** `4.46 / 5`
- **Kategori Dağılımı:**
  - Kahve Dükkânı: `10` işletme
  - Kafe: `5` işletme
  - Restoran: `5` işletme
  - Diğer (Türk Restoranı & Pastane): `2` işletme

---

## Kullanılan Araçlar ve Kaynaklar

- **Kaynak Araç Deposu:** https://github.com/Mahanaicoach/google-maps-scraper-kit
- **API Dokümantasyonu (Yerel):** `http://localhost:8080/api/docs`
- **Teknolojiler:** Git, Docker Compose, PowerShell, CSV

---

## Depo İçeriği

- `README.md` — Çalışma özeti, temel metrikler, kaynak bağlantısı ve depo haritası.
- `docs/veri-toplama-ve-analiz-notlari.md` — Kurulum, API isteği, CSV indirme, PowerShell analiz komutları ve bulgular.
- `scripts/collect-and-analyze.ps1` — API iş isteği, CSV indirme ve PowerShell gruplama/sıralama komutlarının referans betiği.
