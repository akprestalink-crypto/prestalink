# Yeni Hesap Gecis Checklist (Kodlar Korunur)

Bu plan kodlari silmeden sadece giris/hesap tarafini sifirlamak icindir.

## 1) Tek e-posta ile yeni hesaplar
- GitHub: yeni organizasyon veya yeni repo sahipligi
- Vercel: yeni hesap/proje baglantisi
- Render: yeni servis olusturma
- MongoDB Atlas: yeni proje/cluster ve yeni DB kullanicisi

## 2) Yerel dosya hazirligi
- `backend/.env` dosyasini `backend/.env.example` temel alarak sifirdan olustur
- `frontend/.env.local` dosyasini `frontend/.env.example` temel alarak olustur
- Eski token/secrets degerlerini kopyalama

## 3) Zorunlu yeni degerler
- `MONGO_URI` -> yeni Atlas URI
- `JWT_SECRET` -> yeni guclu anahtar
- `CLIENT_URL` -> yeni frontend domain(leri)
- `NEXT_PUBLIC_API_URL` -> yeni backend `/api` adresi

## 4) GitHub / CI / Deploy baglantilari
- Repo Secrets ve Actions secrets degerlerini sifirdan gir
- Vercel environment variables degerlerini sifirdan gir
- Render environment variables degerlerini sifirdan gir
- MongoDB Network Access ve DB User izinlerini yeni yapida tanimla

## 5) Guvenlik ve dogrulama
- Eski secrets anahtarlarini iptal et (revoke/rotate)
- Yeni backend health kontrolu: `/api/health`
- Frontend -> backend istek testleri
- Yeni kullanici kaydi ve giris testi
