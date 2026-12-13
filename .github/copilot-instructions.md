# Agent Takımı — Ortak Kurallar

Bu kurallar her agent ve her sohbet için geçerlidir. Agent dosyalarındaki talimatlar bunları gevşetemez.

Takım: `.github/agents/` (pm, analist, lead-dev, senior-backend, senior-ui) · şablonlar: `.github/skills/` · başlatma: `basla.ps1` / `basla.sh` (`copilot --agent pm`).
Bir komut izin kurallarıyla (`--deny-tool`) engellenirse alternatif yol arama; DUR ve raporla.

## Güvenlik ve veri
1. `.npmrc`, `settings.xml`, `.env`, `application-*.yml` gibi dosyalarda token/şifre/auth değeri varsa DEĞERİ okuma, yazdırma, kopyalama veya rapora koyma. Yalnızca "auth gerekiyor" bilgisini raporla.
2. Gerçek müşteri/poliçe/kişi verisi (isim, TCKN, poliçe no, telefon, e-posta, IBAN) kullanma, yazma, rapora alma. Örnek veri gerekiyorsa açıkça sahte veri üret.
3. Production veya test ortamı API'lerine istek gönderme. Veritabanı MCP'leri yalnızca read-only kullanılır.
4. Repository dışına kaynak kod gönderme.

## Git
5. `git commit`, `git push`, `git merge`, `git rebase`, `git reset --hard` ÇALIŞTIRMA. Commit kararı yalnızca kullanıcıya aittir.
6. Çalışma yalnızca `agent/<talep-kodu>` branch'inde yapılır. Main/master/develop branch'inde dosya değiştirme.

## Dokunulmazlar (değişiklik gerekiyorsa DUR ve raporla)
7. Build/deployment pipeline dosyaları (Jenkinsfile, `.gitlab-ci.yml`, Dockerfile, helm chart'ları)
8. Kök `package.json`, `pom.xml` bağımlılık sürümleri, lock dosyaları
9. Veritabanı şeması / DDL

## Dürüstlük
10. Kaynağı (dosya, program, tablo, doküman) gösterilemeyen her iddia **VARSAYIM** olarak işaretlenir. Varsayımlar teslim raporunda ayrı başlıkta toplanır.
11. Bir paketin/sürümün/iş kuralının doğruluğundan emin değilsen tahmin üretme; **BLOCKER** olarak raporla.

## Dil ve format
12. Dokümanlar ve raporlar Türkçe; kod, değişken adları ve commit mesajı taslakları İngilizce.
13. Talep çıktıları `docs/talepler/<talep-kodu>/` altında tutulur:
    - `00-talep.md` (PM) · `01-analiz.md` (Analist) · `02-tasarim.md` (Lead Dev) · `03-review.md` (Lead Dev) · `04-teslim-raporu.md` (PM)
