# Database Migration Guard

**Windows x64** · **Pro бесплатно / Free Pro** · CLI · MCP

[**Скачать / Download Windows x64**](https://github.com/Allannoo/database-migration-guard/releases/download/v1.0.0-free-pro.1/guard-free-pro-windows-x64.zip) · [SHA-256](https://github.com/Allannoo/database-migration-guard/releases/download/v1.0.0-free-pro.1/guard-free-pro-windows-x64.zip.sha256) · [v1.0.0-free-pro.1](https://github.com/Allannoo/database-migration-guard/releases/tag/v1.0.0-free-pro.1) · [Установка / Setup](PRO.md) · [MCP](mcp.example.json) · [Что нового / Release notes](RELEASE.md)

Сравните две схемы PostgreSQL до развёртывания. Посмотрите, какие изменения требуют ручного решения, прежде чем передавать миграцию в работу.

Compare two PostgreSQL schemas before deployment. Review changes that need a human decision before writing or applying a migration.

![Database Migration Guard · Отчёт по примеру / Example report](walkthrough/preview-ru.png)

[English screenshot](walkthrough/preview-en.png) · [Отчёт на русском](walkthrough/report-ru.html) · [English report](walkthrough/report-en.html) · [Файлы примера / Sample inputs](walkthrough/)

## Условия использования · Availability

**Сейчас инструмент бесплатен для использования.** В этом выпуске Pro включена без регистрации, подписки или ключа. Если появятся платные версии, этот выпуск сохранит доступ к Pro. Условия использования программы входят в архив.

**Currently free to use.** This release includes Pro without registration, a subscription or a key. Future paid versions will not disable Pro in this build. Usage terms are included in the archive.

## Первый отчёт · First report

Скачайте `guard-free-pro-windows-x64.zip` в [Releases](https://github.com/Allannoo/database-migration-guard/releases/tag/v1.0.0-free-pro.1), проверьте контрольную сумму и распакуйте в отдельную папку. Откройте в ней PowerShell. Команда использует файлы из комплекта. Для английского отчёта замените `ru` на `en`.

Get the Windows ZIP from Releases, verify its checksum and extract it to a new folder. Open PowerShell there. This command uses bundled inputs. Replace `ru` with `en` for English.

```powershell
.\guard.cmd plan --actual before.sql --desired after.sql --format html --output report.html --lang ru
```

Откройте `report.html` в браузере. Для повторного запуска укажите новое имя файла.

Open `report.html` in a browser. Use a new filename on each run.

## Разбор примера · Walkthrough

В новой схеме orders поле contact_email исчезло, появились customer_id и status. Инструмент останавливается на неоднозначном изменении. Уточните, куда должны перейти старые адреса. План не меняет базу.

The revised orders table drops contact_email and adds customer_id and status. Guard flags an ambiguous change. Decide how to preserve the original addresses before proceeding. Previewing a plan does not modify the database.

Для воспроизведения скачайте [папку примера](walkthrough/). Откройте в ней PowerShell и замените путь к программе на свой. Полные HTML-отчёты можно скачать и открыть локально.

To reproduce the screenshots, download [the sample files](walkthrough/) and open PowerShell in that folder. Adjust the tool path for your installation. Download the HTML files to view the interactive reports locally.

```powershell
& 'C:\Tools\guard\guard.cmd' plan --actual before.sql --desired after.sql --format html --output review.html --lang en
```

Код 1 в этом примере означает, что требуется проверка изменений. Код 2 указывает на ошибку запуска или входных данных.

Exit code 1 is expected for this example and calls for review. Code 2 indicates a command or input error.

## Обратная связь · Feedback

[Сообщить о проблеме / Open an issue](https://github.com/Allannoo/database-migration-guard/issues). Укажите версию программы, версию Windows и шаги для воспроизведения. Прикладывайте только синтетические данные. Не отправляйте токены, исходный код закрытых проектов или реальные отчёты.

Include the app version, Windows version and reproduction steps. Use synthetic data only. Keep credentials, private code and production reports out of issues.
