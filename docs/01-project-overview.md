# TWM — Travel With Me

## Amaç

TWM, seçili şehirleri turist gözüyle bölge bölge keşfetmeyi oyunlaştıran bir mobil uygulamadır. Kullanıcı bir bölgeye doğrudan geçmez; tanımlı ulaşım rotasını izleyerek bölgeyi açar, görevleri tamamlar ve keşif puanı kazanır.

## İlk sürüm kapsamı

- Şehirler: İstanbul, Ankara, İzmir, Eskişehir ve Nevşehir/Kapadokya.
- İstanbul başlangıç bölgeleri: Tarihi Yarımada, Galata–Karaköy, Kadıköy–Moda, Adalar, Beşiktaş–Ortaköy.
- Gerçek ulaşım düzeninden esinlenen fakat oyun içinde tanımlı sabit rotalar.
- Hava durumuna bağlı oyun teması ve görev önerileri.
- Müzik için ilk sürümde uygulama içi liste önerisi/Spotify yönlendirmesi. Spotify hesabına giriş MVP kapsamı dışındadır.

## Kapsam dışı

- 81 ilin tamamı
- Canlı ulaşım/konum takibi
- Ödeme sistemi
- Spotify API üzerinden kullanıcı hesabı yönetimi

## Teknik başlangıç kararı

- Flutter + Dart
- Firebase Authentication
- Cloud Firestore
- Hava durumu için uzaktan erişilebilir bir API
- Android öncelikli çalışma
