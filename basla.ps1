# Agent takımını GitHub Copilot CLI ile başlatır (PM ana oturum agent'ı olarak).
# Kullanım (hedef repo kökünde):
#   powershell -ExecutionPolicy Bypass -File .\basla.ps1
#   powershell -ExecutionPolicy Bypass -File .\basla.ps1 -Talep "TLP-123 IBAN alanına TR format validasyonu eklensin"
# -Talep verilirse etkileşimsiz (-p) çalışır ve sonunda çıkar; verilmezse etkileşimli oturum açılır.
param(
    [string]$Talep
)

# Geri alınması zor veya kurallara aykırı komutlar: her zaman reddedilir (allow'dan önceliklidir).
$deny = @(
    'shell(git commit)', 'shell(git commit:*)', 'shell(git push)', 'shell(git push:*)', 'shell(git merge)', 'shell(git merge:*)', 'shell(git rebase)', 'shell(git rebase:*)',
    'shell(git reset)', 'shell(git reset:*)', 'shell(git cherry-pick)', 'shell(git cherry-pick:*)', 'shell(git tag)', 'shell(git tag:*)', 'shell(git stash drop)', 'shell(git stash drop:*)',
    'shell(git checkout main)', 'shell(git checkout main:*)', 'shell(git checkout master)', 'shell(git checkout master:*)', 'shell(git checkout develop)', 'shell(git checkout develop:*)',
    'shell(git switch main)', 'shell(git switch main:*)', 'shell(git switch master)', 'shell(git switch master:*)', 'shell(git switch develop)', 'shell(git switch develop:*)',
    'shell(rm -rf)', 'shell(rm -rf:*)',
    'shell(npm install)', 'shell(npm install:*)', 'shell(npm i)', 'shell(npm i:*)', 'shell(npm uninstall)', 'shell(npm uninstall:*)', 'shell(npm update)', 'shell(npm update:*)'
)

# Akışın sormadan ilerlemesi için gereken okuma/build/test komutları.
$allow = @(
    'shell(git status:*)', 'shell(git diff:*)', 'shell(git log:*)', 'shell(git branch:*)',
    'shell(git checkout -b:*)',
    'shell(mvn:*)', 'shell(./gradlew:*)', 'shell(gradlew.bat:*)',
    'shell(npm run:*)', 'shell(npm test:*)',
    'write'
)

$argsList = @('--agent', 'pm')
foreach ($d in $deny)  { $argsList += "--deny-tool=$d" }
foreach ($a in $allow) { $argsList += "--allow-tool=$a" }

if ($Talep) {
    $argsList += @('-p', $Talep)
}

& copilot @argsList
