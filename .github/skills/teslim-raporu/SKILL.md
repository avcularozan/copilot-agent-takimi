---
name: teslim-raporu
description: Otonom akışın sonunda (veya bir durma koşulunda) kullanıcıya commit onayı için sunulan teslim raporunu (04-teslim-raporu.md) yazarken kullanılır.
---

# Teslim raporu

Bu rapor, kullanıcının işi 5 dakikada denetleyip commit kararı verebilmesi içindir. Kısa, somut, kanıtlı yaz. Övgü ve dolgu cümlesi yok.

```markdown
# <Talep kodu> — TESLİM RAPORU   [HAZIR | DURDU]

## Özet
Ne yapıldı, 3-4 cümle. DURDU ise: hangi aşamada ve neden.

## ⚠️ Varsayımlar
Kaynağa dayanmayan ve sonucu etkileyen her şey. Kullanıcı önce buraya bakacak.
| # | Varsayım | Nereden geldi | Yanlışsa etkisi |
|---|---|---|---|

## Değişen dosyalar
| Dosya | Görev | Ne değişti (1 satır) |
|---|---|---|

## Kararlar
| Karar | Alternatif | Gerekçe |
|---|---|---|

## Kapı sonuçları
| Kapı | Sonuç | Tur |
|---|---|---|
| Analiz | ✓ | 1 |
| Tasarım | ✓ | 1 |
| Backend build/test/lint | ✓ 42/42 ✓ | 2 |
| UI build/test/lint | ✓ 18/18 ✓ | 1 |
| Review | 0 kritik, 1 önemli | 2 |
Son doğrulama (PM): build ✓ test ✓

## Açık riskler
Test edilemeyenler, ortamda doğrulanması gerekenler (örn. entegrasyon test ortamı), kapatılmamış ÖNEMLİ bulgular.

## Önerilen commit
```
<type>(<scope>): <özet>

- ...
Refs: <talep-kodu>
```

## Kullanıcıdan beklenen
- [ ] Varsayımları onayla/düzelt
- [ ] `git diff main...HEAD` incele
- [ ] Commit
```

Son satır her zaman: **"Commit için onayınızı bekliyorum."** Commit'i sen atma.
