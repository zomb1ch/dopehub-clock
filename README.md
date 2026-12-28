# Часы и аптайм — демо-программа DopeHub

Пример модуля вида `program`: **отдельная программа со своим окном**, а не панель внутри хаба.

Что показывает:

- текущее время и дату;
- время работы компьютера с момента загрузки (аптайм).

Окно создаётся скриптом `scripts/clock.ps1` через WinForms из комплекта Windows PowerShell.
Node.js, Python и другие среды не требуются. Программа запускается и останавливается из
DopeHub, но работает как самостоятельное приложение.

## Манифест

```json
{
  "schemaVersion": 2,
  "kind": "program",
  "run": {
    "command": "powershell.exe",
    "args": ["-NoProfile", "-ExecutionPolicy", "Bypass", "-STA", "-File", "scripts/clock.ps1"]
  }
}
```

`run` — команда запуска внешней программы. `elevation: "admin"` указывается, если программа
должна работать с правами администратора (тогда Windows покажет UAC).

## Сборка и релиз

```powershell
npm install
npm run pack
```

Релиз `v1.0.0` содержит `com.dopehub.clock-1.0.0.dhmod` и `SHA256SUMS.txt`.
Новая версия: поднимите `version` в `module.json`, закоммитьте и отправьте тег `v<версия>` —
workflow опубликует релиз.

Подробная спецификация формата:
[руководство разработчика DopeHub](https://github.com/zomb1ch/dopehub/blob/main/docs/MODULE_GUIDE.md).
