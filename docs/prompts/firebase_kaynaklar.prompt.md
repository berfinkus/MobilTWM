# Firebase ile kaynakların çevrim içi saklanması

## Amaç
Kimliği doğrulanmış kullanıcının kaynak metinlerini Firestore üzerinde saklamak ve yalnızca kendi kaynaklarına erişmesini sağlamak.

## Durum
Firebase paketleri, kaynak deposu ve kullanıcıya özel güvenlik kuralı hazırlandı. Firebase projesi ve uygulama yapılandırması henüz sağlanmadığı için uygulama ekranları bu depoya bağlanmadı; gerçek oturum ve çevrim içi işlem henüz doğrulanmadı.

## Kabul kriterleri
- Firebase Authentication ile e-posta/şifre kaydı, giriş ve çıkış gerçek projede çalışır.
- Kaynaklar `users/{uid}/sources` altında oluşturulur, listelenir ve silinir.
- Firestore kuralları farklı kullanıcıların kaynaklarına erişimi engeller.
- Ağ kesintisi ve yetki hataları kullanıcıya gösterilir.
- Gerçek Firebase yapılandırması ve kuralları kullanılarak işlemler doğrulanır.
