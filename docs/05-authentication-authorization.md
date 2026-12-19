# Kimlik Doğrulama ve Yetkilendirme

## Kimlik doğrulama

- Firebase Authentication ile e-posta/şifre kayıt ve giriş.
- Güvenli oturum kontrolü ve çıkış.
- Şifre sıfırlama akışı.

## Roller

| Rol | Mobil erişim | Yönetim paneli erişimi |
| --- | --- | --- |
| Gezgin | Kendi keşif, görev, rozet ve profil verileri | Yok |
| İçerik Editörü | Gezgin deneyimi | Şehir, bölge, rota, görev ve içerik yönetimi |
| Yönetici | Gezgin deneyimi | Tüm kullanıcı, rol ve içerik yönetimi |

## Güvenlik kuralları

- Gezgin yalnızca kendi kullanıcı kayıtlarını değiştirebilir.
- Editör kullanıcı/rol yönetemez.
- Yönetici tüm yönetim işlemlerine erişebilir.
- Yetkiler yalnızca arayüzde gizleme ile uygulanmaz; Firestore güvenlik kuralları ve Java web servisleri tarafında da doğrulanır.
