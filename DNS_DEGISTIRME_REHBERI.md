# 🔧 DNS Değiştirme Rehberi - Windows

## Hızlı Çözüm (2 Dakika)

### Adım 1: Ağ Ayarlarına Gidin
1. Windows tuşu + `R` basın
2. `ncpa.cpl` yazın ve Enter'a basın
3. Veya: Ayarlar → Ağ ve İnternet → Bağdaştırıcı seçeneklerini değiştir

### Adım 2: Aktif Bağlantıyı Bulun
- **Wi-Fi** kullanıyorsanız: "Wi-Fi" veya "Kablosuz Ağ Bağlantısı"
- **Ethernet** kullanıyorsanız: "Ethernet" veya "Yerel Ağ Bağlantısı"

### Adım 3: DNS Ayarlarını Değiştirin
1. Aktif bağlantıya **sağ tıklayın** → **Özellikler**
2. **İnternet Protokolü Sürüm 4 (TCP/IPv4)** seçin
3. **Özellikler** butonuna tıklayın
4. **Aşağıdaki DNS sunucu adreslerini kullan** seçeneğini işaretleyin
5. Şu değerleri girin:
   - **Tercih edilen DNS sunucusu:** `8.8.8.8`
   - **Alternatif DNS sunucusu:** `8.8.4.4`
6. **Tamam** → **Tamam**

### Adım 4: DNS Önbelleğini Temizleyin
PowerShell'i yönetici olarak açın ve şu komutu çalıştırın:
```powershell
ipconfig /flushdns
```

### Adım 5: Test Edin
Tarayıcıda şu adresi açın:
```
https://prestalink-theta.vercel.app
```

---

## Alternatif DNS Sunucuları

### Google DNS (Önerilen)
- Tercih edilen: `8.8.8.8`
- Alternatif: `8.8.4.4`

### Cloudflare DNS
- Tercih edilen: `1.1.1.1`
- Alternatif: `1.0.0.1`

### Quad9 DNS
- Tercih edilen: `9.9.9.9`
- Alternatif: `149.112.112.112`

---

## Geri Alma (Eski DNS'e Dönmek)
1. Aynı adımları takip edin
2. **DNS sunucu adreslerini otomatik olarak al** seçeneğini işaretleyin
3. **Tamam** → **Tamam**

---

## Sorun Giderme

### DNS değiştirdim ama hala çalışmıyor
- Tarayıcıyı kapatıp yeniden açın
- Bilgisayarı yeniden başlatın
- Farklı bir DNS sunucusu deneyin (Cloudflare: 1.1.1.1)

### İnternet bağlantım kesildi
- DNS ayarlarını "otomatik" olarak geri alın
- Ağ bağlantınızı kontrol edin

---

**Not:** DNS değiştirmek güvenlidir ve geri alınabilir. Sadece domain çözümlemesini değiştirir, internet bağlantınızı etkilemez.
