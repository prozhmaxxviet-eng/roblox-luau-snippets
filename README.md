# Roblox Luau Snippets

Небольшая подборка готовых скриптов на **Luau** для **Roblox Studio**. Каждый файл содержит комментарии на русском и подходит для старта и разбора на уроках (8+).

## Как использовать

- Файлы `*.server.lua` - создавайте обычный **Script** (в `ServerScriptService` или внутри нужного объекта `Part`).
- Файлы `*.client.lua` - создавайте **LocalScript** (внутри `ScreenGui` / кнопки `TextButton`).

## Список скриптов

| Файл | Куда положить | Что делает |
|---|---|---|
| [`scripts/leaderstats.server.lua`](./scripts/leaderstats.server.lua) | `ServerScriptService` | Создает таблицу статистики игрока: `Coins` и `Stage` |
| [`scripts/checkpoint.server.lua`](./scripts/checkpoint.server.lua) | Внутрь `Part` чекпоинта | Сохраняет текущий этап (`Stage`) и меняет точку возрождения |
| [`scripts/kill-brick.server.lua`](./scripts/kill-brick.server.lua) | Внутрь `Part` лавы / ловушки | Сбрасывает здоровье персонажа при касании (с защитой от повторных срабатываний) |
| [`scripts/coin-collect.server.lua`](./scripts/coin-collect.server.lua) | Внутрь `Part` монеты | Вращает монету, начисляет `+1` к `Coins` и возвращает ее через 5 секунд |
| [`scripts/ui-button-click.client.lua`](./scripts/ui-button-click.client.lua) | Внутрь `TextButton` | Добавляет плавный отклик кнопки при нажатии и обновляет текст |
