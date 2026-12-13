# knowledge/

Domain bilgisinin yaşadığı yer. Şu an analist ve lead-dev buraya bakıyor; ileride eklenecek uzman agent'lar (çekirdek sistem, satış portalı vb.) **asıl olarak buradan beslenecek**.

```
knowledge/
├── cekirdek/       süreçler, evrak kodları, switch'ler, task programları, sık PL/I programları
├── portal/         modüller, çekirdek sisteme aktarım akışları, legacy kısıtlar
└── ortak/          ortamlar (ortam adları — URL/secret YAZMA), terimler sözlüğü
```

## Yazım kuralları
- Bir dosya = bir konu. Kısa başlık, kısa paragraflar, tablolar.
- Her bilginin kaynağı (doküman, kod yolu, kişi/tarih) altında.
- Gerçek müşteri verisi, secret, production URL yok.
- Her tamamlanan talepten sonra öğrenilen kalıcı bilgi buraya eklenir.

## Uzman agent eklerken
1. İlgili klasörde en az 5-10 dosya biriktiğinde uzman agent'ı ekle.
2. Uzman read-only olur (`tools: ["read", "grep", "glob"]`), başka agent çağırmaz, her cevapta kaynak + güven seviyesi verir.
3. `.github/agents/<uzman>.agent.md` olarak ekle; `pm.agent.md` ile analist ve lead-dev talimatlarına "X konusunda <uzman>'a danış" satırını ekle.
