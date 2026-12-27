# Database Migration Guard · Windows x64

## Установка · Setup

1. Скачайте `guard-free-pro-windows-x64.zip` и `guard-free-pro-windows-x64.zip.sha256` в [Releases](https://github.com/Allannoo/database-migration-guard/releases/tag/v1.0.0-free-pro.1). Автоматический архив Source code не содержит готовой программы.
2. Выполните в PowerShell в папке загрузки команду ниже. Сравните результат с SHA-256 издателя. При несовпадении не запускайте программу.
3. Распакуйте весь архив в новую папку. Устанавливать Python отдельно для запуска программы не требуется.

1. Download `guard-free-pro-windows-x64.zip` and `guard-free-pro-windows-x64.zip.sha256` from [Releases](https://github.com/Allannoo/database-migration-guard/releases/tag/v1.0.0-free-pro.1). The automatic Source code archive does not include the application.
2. Run the command below in PowerShell in the download folder. Compare with the published SHA-256 value. Stop if they differ.
3. Extract the entire ZIP into a new directory. A separate Python installation is unnecessary for running the application.

```powershell
Get-FileHash -Algorithm SHA256 .\guard-free-pro-windows-x64.zip
```

Если Windows сообщает об отсутствии `VCRUNTIME140.dll`, установите [Microsoft Visual C++ Redistributable x64](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-170). Не загружайте отдельные DLL и не отключайте защиту Windows.

If Windows reports a missing `VCRUNTIME140.dll`, install [Microsoft Visual C++ Redistributable x64](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-170). Avoid standalone DLL downloads and leave Windows protection enabled.

## Проверка запуска · Verify installation

Откройте PowerShell в распакованной папке. Ожидается редакция `pro` и статус `free_pro`.

Open PowerShell in the extracted folder. Look for edition `pro` and status `free_pro`.

```powershell
.\guard.cmd --help
.\guard.cmd --version
.\guard.cmd license status
```

Для работы из командной строки используйте `guard.cmd`.

Use `guard.cmd` from PowerShell.

Первый отчёт на русском · First report in Russian

```powershell
.\guard.cmd plan --actual before.sql --desired after.sql --format html --output report.html --lang ru
```

Откройте `report.html` в браузере. Для повторного запуска используйте другое имя файла.

Open `report.html` in a browser. Use `--lang en` for English and pick a new filename each time.

Код 1 в примере означает, что план требует проверки. Откройте отчёт перед принятием решения. Команда plan не применяет изменения.

Exit code 1 means the sample plan needs review. Open the report before deciding how to proceed. The plan command does not apply changes.

## MCP · stdio

[Пример JSON для клиентов с mcpServers · JSON configuration example](mcp.example.json). Замените оба пути на свои. Replace both paths before starting the client.

Укажите абсолютный путь к программе и отдельную папку, которую разрешено анализировать. Не передавайте диск целиком. Используйте доверенный клиент. Ответы инструмента могут попасть к поставщику модели.

Set the absolute program path and a dedicated permitted folder. Avoid granting access to an entire drive. Use a trusted client. Your AI provider may receive tool responses.

```powershell
& 'C:\Tools\guard\guard.cmd' mcp --root 'C:\Work\Sample'
```

Команда запускает сервер, который ждёт сообщений от клиента. Закройте клиент для остановки. Чтобы удалить портативную программу, сохраните свои отчёты отдельно и удалите распакованную папку.

The server waits for client messages. Close the client to stop it. To remove the portable application, save reports separately and delete the extracted folder.

## Обновление · Updating

Закройте приложение и остановите клиент MCP. Сохраните отчёты за пределами папки установки. Проверьте сумму нового архива, распакуйте его отдельно и обновите пути в клиенте. Запустите проверку версии и первый отчёт перед удалением старой папки.

Close the application and MCP client. Keep your reports outside the installation directory. Verify and extract the new package into its own folder, then update the client paths. Check the edition and run a report before removing the old folder.
