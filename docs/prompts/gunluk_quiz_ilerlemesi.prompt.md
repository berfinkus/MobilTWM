---
description: "Günlük quiz ilerlemesini doğru ve kalıcı göster"
---

# Günlük quiz ilerlemesi

## Amaç ve kapsam
TWM ana ekranında günlük çözülen soru ve doğru cevap sayılarını, kullanıcı gerçekten bitirdiği quizlere göre göster. Günlük hedef kayıt sırasında seçilen değerdir.

## Bağlam
- Flutter ve Dart kullan; `LearningShell` ve `QuizSessionScreen` akışlarını incele.
- Mevcut cihaz içi hesap sistemi geçici prototiptir; Firebase entegrasyonu gereksinimdir.
- Kişisel ilerlemeyi e-posta ve yerel takvim günü ile ayır; uygulama yeniden açıldığında aynı günün değerleri geri yüklensin.

## Senaryolar
- Yeni kullanıcının günlük çözülen ve doğru sayıları sıfırdır.
- Kullanıcı bir quizi tamamladığında toplam soru ve doğru sayıları artar.
- Quiz yarım bırakılırsa tamamlanmış sonuç eklenmez.
- Başka günün veya başka hesabın ilerlemesi gösterilmez.
- Görsel sayaç gerçek zamanlı çalışmıyorsa ekranda sabit süre gösterme.

## Sınırlar ve kabul kriterleri
- Başka özellikleri silme; mevcut bordo/krem/mavi temayı koru.
- `flutter analyze` ve `flutter test` çalıştır; başarısızlıkları raporla.
- Yerel veriyi çevrim içi veya kimlik doğrulamalı sistem olarak tanıtma; Firebase eklenene dek geçici olarak belirt.
