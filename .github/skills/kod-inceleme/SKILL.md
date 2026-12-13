---
name: kod-inceleme
description: Bir branch'teki değişiklikleri tasarıma ve kalite kurallarına göre incelerken (03-review.md) kullanılır. Java/Spring ve Angular için kontrol listesi ile bulgu sınıflandırmasını içerir.
---

# Kod inceleme

## 1. Kapsam kontrolü
- `git status --short` + `git diff --stat` (commit varsa `git diff main...HEAD --stat`) → değişen her dosya `02-tasarim.md`'deki bir göreve bağlı mı? Bağlı değilse **KRİTİK (kapsam kayması)**.
- Tasarımdaki her görev yapılmış mı? Yapılmayan **KRİTİK**.
- Dokunulmaz dosyalardan (pipeline, lock, kök bağımlılık, DDL) biri değişti mi? **KRİTİK**.

## 2. Doğruluk
- Her iş kuralı (K…) kodda karşılanmış mı? Analizdeki test senaryoları (T…) testlerde var mı?
- Null/boş liste/servis hatası/timeout durumları ele alınmış mı?
- Mevcut davranış bozulmuş mu? (değişen public metot imzaları, değişen default değerler, kaldırılan validasyonlar)

## 3. Testler
- Yeni/değişen davranışın testi var mı? Test gerçekten assert ediyor mu, yoksa sadece çalışıyor mu?
- `@Disabled`, `@Ignore`, `xit`, `xdescribe`, `fdescribe`, yorum satırına alınmış test → **KRİTİK**.

## 4. Güvenlik ve veri
- Hardcoded secret, token, şifre, ortam URL'i → **KRİTİK**
- Logda/test verisinde gerçek kişi verisi → **KRİTİK**
- SQL string birleştirme (injection), doğrulanmamış kullanıcı girdisi → **KRİTİK**

## 5. Java / Spring
- Projenin Java sürümüyle uyumlu mu?
- Exception yutuluyor mu (`catch (Exception e) {}`)?
- Transaction sınırları doğru mu?
- Logging mevcut formatta mı, seviye doğru mu?

## 6. Angular
- Projenin Angular sürümüyle uyumlu mu?
- Subscription sızıntısı (unsubscribe / async pipe / takeUntil)?
- Kurumsal design system / mevcut UI kütüphanesi dışında ad-hoc stil/component?
- a11y: label, aria, klavye erişimi
- Kullanıcı metinleri i18n'de mi (projede varsa)?

## 7. Bakım
- Mevcut pattern'e uygun mu? Ölü kod, kopyala-yapıştır tekrar var mı?

## Bulgu sınıfları
- **KRİTİK:** Merge edilemez. Geliştiriciye geri döner.
- **ÖNEMLİ:** Düzeltilmeli; düzeltilmezse teslim raporunda "açık risk" olarak görünür.
- **ÖNERİ:** İsteğe bağlı, raporda listelenir.

## 03-review.md formatı
```markdown
# <Talep kodu> — Review (tur N)
Build ✓/✗ · Test a/b · Lint ✓/✗
| # | Sınıf | Dosya:satır | Sorun | Öneri | Sahibi |
|---|---|---|---|---|---|
```
