# 🌐 prestalink.app Domain Satın Alma ve Vercel'e Ekleme Rehberi

## 📋 Adım Adım Rehber

---

## ADIM 1: Domain Satın Alma

### 1.1. Namecheap'ten Satın Alın (Önerilen)

1. **Namecheap'e gidin:**
   - https://www.namecheap.com/domains/registration/results/?domain=prestalink.app

2. **Domain'i sepete ekleyin:**
   - `prestalink.app` domain'ini bulun
   - **Add to Cart** butonuna tıklayın
   - Fiyat: ~$20-30/yıl

3. **Ödeme yapın:**
   - Sepete gidin
   - Ödeme bilgilerinizi girin
   - Domain'i satın alın

4. **Hesap oluşturun (eğer yoksa):**
   - Namecheap hesabı oluşturun
   - Email doğrulaması yapın

---

## ADIM 2: Vercel'e Domain Ekleme

### 2.1. Vercel Dashboard'a Gidin

1. https://vercel.com/dashboard
2. `prestalink-theta` (veya proje adınız) projesini seçin
3. **Settings** → **Domains**

### 2.2. Domain Ekle

1. **Add Domain** butonuna tıklayın
2. Domain adını yazın: `prestalink.app`
3. **Add** tıklayın

### 2.3. DNS Kayıtlarını Alın

Vercel size DNS kayıtlarını gösterecek. Şunlardan biri olacak:

**Seçenek A: CNAME Record (Önerilen)**
```
Type: CNAME
Name: @ (veya boş)
Value: cname.vercel-dns.com
```

**Seçenek B: A Record**
```
Type: A
Name: @ (veya boş)
Value: 76.76.21.21 (Vercel'in IP'si)
```

**Not:** Vercel hangi kaydı istediğini gösterecek, onu kullanın.

---

## ADIM 3: Namecheap'te DNS Ayarları

### 3.1. Namecheap'e Giriş Yapın

1. https://www.namecheap.com → **Sign In**
2. **Domain List** → `prestalink.app` domain'ine tıklayın

### 3.2. Advanced DNS Ayarları

1. **Advanced DNS** sekmesine gidin
2. Mevcut DNS kayıtlarını kontrol edin

### 3.3. Vercel DNS Kayıtlarını Ekleyin

**Eğer Vercel CNAME istiyorsa:**

1. **Add New Record** butonuna tıklayın
2. Şu bilgileri girin:
   - **Type:** CNAME Record
   - **Host:** @ (veya boş bırakın)
   - **Value:** Vercel'den aldığınız CNAME (örn: `cname.vercel-dns.com`)
   - **TTL:** Automatic (veya 3600)
3. **Save** (yeşil tik) tıklayın

**Eğer Vercel A Record istiyorsa:**

1. **Add New Record** butonuna tıklayın
2. Şu bilgileri girin:
   - **Type:** A Record
   - **Host:** @ (veya boş bırakın)
   - **Value:** Vercel'den aldığınız IP adresi (örn: `76.76.21.21`)
   - **TTL:** Automatic (veya 3600)
3. **Save** (yeşil tik) tıklayın

### 3.4. Mevcut Kayıtları Temizleyin (Önemli!)

Eğer `@` için başka A veya CNAME kayıtları varsa:
1. Onları **Remove** (kırmızı çöp kutusu) ile silin
2. Sadece Vercel'in kaydı kalmalı

---

## ADIM 4: SSL Sertifikası (Otomatik)

Vercel otomatik olarak SSL sertifikası sağlar:
- ⏳ DNS yayılımı: 5-60 dakika
- ✅ SSL aktif olunca Vercel Dashboard'da bildirim alırsınız
- 🔒 HTTPS otomatik olarak aktif olur

---

## ADIM 5: Test

### 5.1. DNS Yayılımını Kontrol Edin

1. https://dnschecker.org adresine gidin
2. Domain: `prestalink.app` yazın
3. **CNAME** veya **A Record** seçin
4. **Search** tıklayın
5. Tüm sunucularda doğru IP/CNAME görünmeli

**Not:** DNS yayılımı 5-60 dakika sürebilir. Bazen 24 saate kadar çıkabilir.

### 5.2. Siteyi Test Edin

DNS yayılımı tamamlandıktan sonra:
1. Tarayıcıda açın: `https://prestalink.app`
2. SSL kilidi görünmeli (🔒)
3. Site açılmalı
4. VPN olmadan çalışmalı!

---

## ADIM 6: Environment Variable Güncelleme (Opsiyonel)

Vercel'de `NEXT_PUBLIC_API_URL` zaten doğru ayarlanmış olmalı. Ama kontrol edin:

1. Vercel Dashboard → Settings → Environment Variables
2. `NEXT_PUBLIC_API_URL` = `https://prestalink-backend.onrender.com/api`
3. Eğer yoksa ekleyin

---

## ⚠️ Önemli Notlar

### DNS Yayılımı
- İlk yayılım: 5-60 dakika
- Bazen 24 saate kadar çıkabilir
- Sabırlı olun!

### SSL Sertifikası
- Vercel otomatik sağlar (Let's Encrypt)
- DNS yayılımı tamamlandıktan sonra aktif olur
- Manuel bir şey yapmanıza gerek yok

### Domain Yenileme
- Domain'i her yıl yenilemeniz gerekir
- Namecheap otomatik hatırlatma gönderir
- Fiyat: ~$20-30/yıl

---

## 🎯 Kontrol Listesi

- [ ] Domain satın alındı (Namecheap)
- [ ] Vercel Dashboard'da domain eklendi
- [ ] Namecheap'te DNS kayıtları yapıldı
- [ ] Eski DNS kayıtları temizlendi
- [ ] DNS yayılımı kontrol edildi (dnschecker.org)
- [ ] Site açılıyor: `https://prestalink.app`
- [ ] SSL aktif (🔒 görünüyor)
- [ ] VPN olmadan çalışıyor

---

## 🆘 Sorun Giderme

### Domain ekledim ama çalışmıyor
- DNS yayılımını bekleyin (5-60 dakika)
- https://dnschecker.org ile kontrol edin
- Vercel Dashboard'da domain durumunu kontrol edin

### SSL sertifikası aktif değil
- DNS yayılımını bekleyin
- Vercel otomatik SSL sağlar (24 saat içinde)

### Hala VPN gerekiyor
- DNS yayılımının tamamlanmasını bekleyin
- Farklı bir DNS sunucusu deneyin (8.8.8.8)
- Tarayıcı cache'ini temizleyin

---

## ✅ Başarı!

Domain satın alıp Vercel'e ekledikten sonra:
- `https://prestalink.app` adresi çalışacak
- VPN olmadan erişilebilir olacak
- SSL otomatik aktif olacak
- Profesyonel görünecek!

**İyi şanslar!** 🚀
