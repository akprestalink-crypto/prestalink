# 🌐 Custom Domain Ekleme Rehberi - Vercel

## Neden Custom Domain?
- ✅ Coğrafi kısıtlamaları aşar
- ✅ Profesyonel görünüm
- ✅ Daha kolay hatırlanır
- ✅ SEO avantajı

---

## Adım 1: Domain Satın Alma (İsteğe Bağlı)

### Önerilen Domain Sağlayıcıları:
1. **Namecheap** (Önerilen) - $10-15/yıl
   - https://www.namecheap.com
   - Kolay kullanım, iyi fiyat

2. **Google Domains** - $12/yıl
   - https://domains.google
   - Google entegrasyonu

3. **GoDaddy** - $12-15/yıl
   - https://www.godaddy.com
   - Yaygın kullanım

### Domain Önerileri:
- `prestalink.com`
- `prestalink.app`
- `prestalink.net`
- `getprestalink.com`

---

## Adım 2: Vercel'de Domain Ekleme

### 2.1. Vercel Dashboard'a Gidin
1. https://vercel.com/dashboard
2. `prestalink-theta` projesini seçin
3. **Settings** → **Domains**

### 2.2. Domain Ekle
1. **Add Domain** butonuna tıklayın
2. Domain adınızı yazın (örn: `prestalink.com`)
3. **Add** tıklayın

### 2.3. DNS Kayıtlarını Alın
Vercel size DNS kayıtlarını verecek:
- **A Record** veya **CNAME Record**
- Örnek: `CNAME prestalink.com → cname.vercel-dns.com`

---

## Adım 3: Domain Sağlayıcınızda DNS Ayarları

### Namecheap Örneği:
1. Namecheap'a giriş yapın
2. **Domain List** → Domain'inize tıklayın
3. **Advanced DNS** sekmesine gidin
4. Vercel'den aldığınız DNS kayıtlarını ekleyin:
   - **Type:** CNAME
   - **Host:** @ (veya www)
   - **Value:** Vercel'den aldığınız CNAME
   - **TTL:** Automatic
5. **Save** tıklayın

### Google Domains Örneği:
1. Google Domains'e giriş yapın
2. Domain'inizi seçin
3. **DNS** sekmesine gidin
4. **Custom resource records** bölümüne gidin
5. Vercel'den aldığınız kayıtları ekleyin

---

## Adım 4: SSL Sertifikası (Otomatik)

Vercel otomatik olarak SSL sertifikası sağlar:
- ⏳ DNS yayılımı: 5-60 dakika
- ✅ SSL aktif olunca bildirim alırsınız

---

## Adım 5: Test

DNS yayılımı tamamlandıktan sonra:
1. Tarayıcıda domain'inizi açın: `https://prestalink.com`
2. SSL kilidi görünmeli
3. Site açılmalı

---

## Ücretsiz Alternatif: Freenom (Test İçin)

Eğer sadece test için domain istiyorsanız:
1. https://www.freenom.com
2. Ücretsiz domain (.tk, .ml, .ga, .cf)
3. Aynı DNS ayarlarını yapın

**Not:** Ücretsiz domain'ler profesyonel görünmeyebilir.

---

## Sorun Giderme

### Domain ekledim ama çalışmıyor
- DNS yayılımı için 24-48 saat bekleyin
- DNS kontrolü: https://dnschecker.org
- Vercel Dashboard'da domain durumunu kontrol edin

### SSL sertifikası aktif değil
- DNS yayılımını bekleyin
- Vercel otomatik olarak SSL sağlar (Let's Encrypt)

---

## Maliyet Özeti

| Seçenek | Maliyet | Süre |
|---------|---------|------|
| DNS Değiştirme | Ücretsiz | 2 dakika |
| Custom Domain | $10-15/yıl | 5-60 dakika |
| VPN | Ücretsiz/Ücretli | Anında |

---

**Öneri:** Önce DNS değiştirmeyi deneyin. Çalışmazsa custom domain ekleyin.
