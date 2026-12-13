---
name: analiz-dokumani
description: Bir talep için iş analizi dokümanı (01-analiz.md) yazarken kullanılır. Mevcut/istenen davranış, kaynaklı iş kuralları, etki alanı, test senaryoları ve açık sorular şablonunu içerir.
---

# Analiz dokümanı şablonu

`docs/talepler/<talep-kodu>/01-analiz.md` dosyasını aşağıdaki başlıklarla yaz. Başlık atlama; içerik yoksa "Yok" yaz.

```markdown
# <Talep kodu> — <Kısa başlık> · Analiz

## 1. Amaç
Talebin iş hedefi, 2-3 cümle.

## 2. Mevcut durum
Bugün sistem nasıl çalışıyor? Akış adım adım. Her adımın yanında kaynak.

## 3. İstenen durum
Talep sonrası akış. Değişen adımları **kalın** yaz.

## 4. İş kuralları
| # | Kural | Kaynak | Durum |
|---|---|---|---|
| K1 | ... | `dosya.java:120` / program / tablo / doküman | Doğrulandı / VARSAYIM |

## 5. Etki alanı
| Bileşen | Tür (backend/UI/batch/DB/entegrasyon) | Etki |
|---|---|---|

## 6. Kapsam dışı
Bu talepte yapılmayacak olanlar.

## 7. Test senaryoları
| # | Senaryo | Ön koşul | Beklenen sonuç | Kural |
|---|---|---|---|---|
| T1 | Mutlu yol | ... | ... | K1 |
Mutlaka dahil et: boş/null veri, servis erişilemez, mükerrer çalıştırma, yetkisiz kullanıcı, sınır değerler.

## 8. Açık sorular
| # | Soru | Kime | Etkisi |
|---|---|---|---|
```

## Kalite kontrol (yazdıktan sonra kendin kontrol et)
- Her kabul kriteri (00-talep.md) en az bir K ve bir T'ye bağlı mı?
- VARSAYIM sayısı, toplam kural sayısının yarısını geçiyor mu? Geçiyorsa raporda belirt.
- Gerçek müşteri/poliçe verisi var mı? Varsa sil.
