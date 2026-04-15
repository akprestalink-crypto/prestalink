# PrestaLink API Test Report

**Test Tarihi:** 29.03.2026 23:00:47

## Özet

- ✅ Başarılı: 11
- ❌ Başarısız: 0
- ⚠️  Uyarı: 2
- 📊 Toplam: 13

## ✅ Başarılı Testler

1. **GET http://localhost:5000**
   - Status: 200
   - Açıklama: Backend root endpoint

2. **POST http://localhost:5000/api/auth/login**
   - Status: 401
   - Açıklama: General login endpoint

3. **POST http://localhost:5000/api/auth/user/login**
   - Status: 401
   - Açıklama: User login endpoint

4. **POST http://localhost:5000/api/auth/recruiter/login**
   - Status: 401
   - Açıklama: Recruiter login endpoint

5. **POST http://localhost:5000/api/auth/admin/login**
   - Status: 401
   - Açıklama: Admin login endpoint

6. **POST http://localhost:5000/api/auth/register**
   - Status: 400
   - Açıklama: Register endpoint

7. **GET http://localhost:5000/api/jobs**
   - Status: 200
   - Açıklama: Get all jobs

8. **GET http://localhost:5000/api/jobs/invalid-id**
   - Status: 404
   - Açıklama: Get job by invalid ID

9. **GET http://localhost:5000/api/applications/user/invalid-id**
   - Status: 401
   - Açıklama: Get user applications (no auth)

10. **POST http://localhost:5000/api/applications**
   - Status: 401
   - Açıklama: Create application (no auth)

11. **POST http://localhost:5000/api/auth/user/login**
   - Status: 200
   - Açıklama: Sara User login successful

## ⚠️  Uyarılar

1. **POST http://localhost:5000/api/auth/recruiter/login**
   - Beklenen: 200, Gelen: 403
   - Açıklama: Sara Recruiter login

2. **POST http://localhost:5000/api/auth/admin/login**
   - Beklenen: 200, Gelen: 403
   - Açıklama: Sara Admin login

