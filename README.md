# Copilot CLI Agent Takımı (v1)

GitHub Copilot CLI için 5 rollü, otonom çalışan geliştirme takımı. Tek insan onayı: **commit**.

## Takım
| Agent | Rol | Yazabildiği |
|---|---|---|
| `pm` | PO/PM + orkestratör (**ana oturum agent'ı**) | `00-talep.md`, `04-teslim-raporu.md`, branch açma |
| `analist` | İş analizi (subagent) | `01-analiz.md` |
| `lead-dev` | Tasarım + kod incelemesi (subagent) | `02-tasarim.md`, `03-review.md` |
| `senior-backend` | Java/Spring geliştirme (subagent) | backend kodu + testler |
| `senior-ui` | Angular geliştirme (subagent) | frontend kodu + testler |

## Akış
```
basla.ps1 / basla.sh   (= copilot --agent pm + izin kuralları)
   └─ pm ─► analist ─► lead-dev (tasarım) ─► senior-backend / senior-ui ─► lead-dev (review) ─► pm: teslim raporu
            [kapı 1]       [kapı 2]               [kapı 3: build/test/lint]        [kapı 4]
                                                                                          │
                                                                                SEN: commit (kendi terminalinde)
```
Her kapı en fazla 3 tur. Durma koşullarında pm işi bırakıp "DURDU" raporu verir.

## Dosyalar
| Dosya | Görevi |
|---|---|
| `.github/copilot-instructions.md` | Ortak kurallar (tüm agent'lar) |
| `.github/agents/*.agent.md` | 5 agent. Subagent'larda `include-custom-instructions: true` var; yoksa ortak kuralları görmezler. |
| `.github/skills/*/SKILL.md` | Doküman şablonları ve review kontrol listesi |
| `basla.ps1` / `basla.sh` | PM'i izin kurallarıyla başlatır |
| `knowledge/` | Domain bilgisi (ileride uzman agent'lar buradan beslenir) |
| `docs/talepler/` | Her talebin çıktıları |

## Kurulum
1. Bu repoyu klonla.
2. `.github/`, `knowledge/`, `docs/`, `basla.ps1`, `basla.sh` dosyalarını hedef reponun köküne kopyala (hedef repoda `.github/copilot-instructions.md` varsa içerikleri birleştir).
3. Hedef repo kökünde Copilot CLI'yi bir kez etkileşimli aç (`copilot`) ve klasöre güven onayını ver.
4. `/agent` komutuyla 5 agent'ın listelendiğini kontrol et.
5. MCP'lerini (veritabanı, katalog, log) ekle ve `analist.agent.md` / `lead-dev.agent.md` içindeki `tools` listesine ekle — ya da `tools` satırını silerek tüm araçları açık bırak.
6. Ek skill'lerini (ör. PL/I zincir takibi, güvenli DB2 sorgusu, log analizi) `.github/skills/` altına koy.
7. Ana branch adı `main` değilse `lead-dev.agent.md` ve `kod-inceleme` skill'indeki `main` ifadelerini güncelle.
8. Uzaktaki main/develop için **branch protection** açık olsun. Asıl güvence o.

## Kullanım
```powershell
# Etkileşimli: PM açılır, talebi yazarsın
powershell -ExecutionPolicy Bypass -File .\basla.ps1

# Etkileşimsiz: talep verilir, bitince çıkar
powershell -ExecutionPolicy Bypass -File .\basla.ps1 -Talep "TLP-123 Başvuru ekranında IBAN alanına TR format validasyonu eklensin"
```
Akış sonunda `docs/talepler/<kod>/04-teslim-raporu.md` gelir. Diff'i incele, commit'i kendi terminalinde at.

## İzinler
Copilot CLI'da izin kuralları repoda bir ayar dosyasında değil, komut satırında verilir. Bu yüzden `basla.*` script'leri var:
- **`--deny-tool`** (her zaman reddedilir, `--allow-all` olsa bile): commit, push, merge, rebase, reset, cherry-pick, tag, main/master/develop'a geçiş, `rm -rf`, `npm install/i/uninstall/update`.
- **`--allow-tool`** (sormadan çalışır): git okuma komutları, `git checkout -b`, `mvn`, `gradlew`, `npm run`, `npm test`, dosya yazma.
- Bunların dışındaki her komut için Copilot onay ister. Subagent'lar kullanıcıya soru soramaz; listede olmayan bir komut gerekirse agent izinli bir alternatife geçer ya da durup raporlar.
- `.env`, `.npmrc`, `settings.xml` okuma yasağı ve dokunulmaz dosyalar (pipeline, lock, DDL) ortak kurallar + review kapısı ile korunur.

**İlk kullanımda doğrula:** Kurallardaki komut kalıpları (`shell(git push)`, `shell(npm run:*)`) Copilot CLI belgelerine göre yazıldı. Kendi sürümünde bir kez `git push` gibi yasaklı bir komut iste ve reddedildiğini gör.

## İlk deneme
Daha önce elle yaptığın, sonucu bilinen küçük bir işi ver (örn. bir validasyon değişikliği). Teslim raporunu kendi çıktınla karşılaştır; sapmaları ilgili agent dosyasına kural olarak ekle.

## Yol haritası
- v1: bu 5 rol
- v2: `knowledge/` doldukça alan uzmanları (read-only danışman agent'lar)
- v3: ayrı QA/test agent'ı, log tabanlı olay inceleme akışı
