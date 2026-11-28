# atlas lite

Замена Atlas для Bee Swarm Simulator. Интерфейс на **Elerium v2**, иконки — **Lucide** (`latte-soft/lucide-roblox`).

Версия: **0.1.1**

## Версии

- `0.1.1` — разделы слева, поиск по функциям, сворачивание справа, округление чисел
- `0.1` — первая сборка

Правило: каждое обновление +0.0.1 (`0.1` → `0.1.1`), крупное — +0.1 (`0.1.1` → `0.2`).

## Запуск

Вставить в исполнитель:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/OWNER/atlas-lite/main/loader.lua"))()
```

Либо скопировать содержимое `atlas.lua` целиком и вставить в исполнитель — файл самодостаточный, ничего не докачивает.

- **RightShift** — свернуть / развернуть окно
- `getgenv().atlasRun = false` — остановить все потоки

## Что работает

| Раздел | Функция |
|---|---|
| Home | Honey / Pollen / Capacity в реальном времени, определение своего улья |
| Home | **Вернуться к улью** — ищет улей по `Owner`, телепорт в `SpawnPos` |
| Farming | **Autofarm** — телепорт в центр поля + `ToolCollect` каждые 0.35 с |
| Farming | **Auto Sprinkler** — `PlayerActivesCommand` со `Sprinkler Builder` |
| Farming | **Farm Sprouts** — обход всех `Sprout` в `workspace.Sprouts` |
| Farming | **Авто-конверт** — при пыльце ≥ 95% возврат к улью и конвертация |

## Что пока заглушка

`Auto Dig`, `Auto Plant Sprouts`, `Plant During Day/Night`, `Guiding Star`, `Natro Patterns`, `Puffshrooms`, `Robo Bear`, а также разделы Combat / Quests / Planters / Toys / Webhook / Config / Debug.

Причина: механики не подтверждены ни кодом атласа, ни документацией. Пути и события угадывать не стал.

## Сборка из исходников

```
real/myatlas/lib/Elerium.lua     библиотека интерфейса
real/myatlas/lib/lucide.luau     иконки Lucide
real/myatlas/ui_elerium.lua      наш интерфейс и функции
real/dev/build.ps1               сборка -> dist/atlas.lua
real/dev/ui_test.ps1             прогон в моке + превью окна
```

`atlas.lua` в корне — собранный результат, руками не правится.

## Лицензии

- Elerium v2 — `memejames/elerium-v2-ui-library`
- Lucide — ISC, порт для Roblox `latte-soft/lucide-roblox` (MIT)
