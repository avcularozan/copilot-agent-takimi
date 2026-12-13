---
name: tasarim-dokumani
description: Onaylı bir analizden teknik çözüm tasarımı (02-tasarim.md) yazarken kullanılır. Seçenek değerlendirmesi, kontrat değişiklikleri, backend/UI görev listesi, riskler ve rollback şablonunu içerir.
---

# Tasarım dokümanı şablonu

`docs/talepler/<talep-kodu>/02-tasarim.md`:

```markdown
# <Talep kodu> — Tasarım

## 1. Özet
Seçilen yaklaşım, 3-4 cümle.

## 2. Seçenekler
| Seçenek | Artı | Eksi | Karar |
|---|---|---|---|
| A | | | ✓ seçildi |
| B | | | |
Karar gerekçesi: ...

## 3. Etkilenen bileşenler
| Bileşen | Dosya(lar) | Değişiklik türü |
|---|---|---|

## 4. Kontrat değişiklikleri
Endpoint / mesaj / tablo kolonu. Request-response örneği (sahte veriyle).
Geriye uyumlu mu? Değilse kim etkilenir?

## 5. Görevler
### Backend
| # | Görev | Dosya(lar) | Kural | Kabul kriteri | Test |
|---|---|---|---|---|---|
| B1 | | | K1 | | `XServiceTest#...` |

### UI
| # | Görev | Dosya(lar) | Kural | Kabul kriteri | Test |
|---|---|---|---|---|---|
| U1 | | | K3 | | `x.component.spec.ts` |

Bağımlılık: (örn. U2, B1'in kontratına bağlı)

## 6. Riskler
| Risk | Olasılık | Etki | Önlem |
|---|---|---|---|

## 7. Geri alma
Canlıda sorun olursa nasıl geri alınır? (switch/feature flag, revert, veri düzeltme)

## 8. Analizden devralınan varsayımlar
01-analiz.md'deki VARSAYIM satırları ve tasarımı nasıl etkiledikleri.
```

## Kurallar
- Görevler, bir geliştiricinin soru sormadan uygulayabileceği kadar net olmalı: hangi dosya, hangi metot, ne değişecek.
- Bir görev 1 günden büyük görünüyorsa böl.
- Mevcut pattern'i izle; yeni kütüphane/framework önerme. Gerekiyorsa BLOCKER.
