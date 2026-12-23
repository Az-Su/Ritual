# Ritual

![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![iOS 27+](https://img.shields.io/badge/iOS-27%2B-lightgrey)
![Tuist](https://img.shields.io/badge/project-Tuist-6236FF)
![License: MIT](https://img.shields.io/badge/license-MIT-green)

**Трекер привычек для iPhone, в котором день собирает цвет.**
Невыполненная привычка нейтральна. После отметки её цвет выливается из иконки на карточку,
а оттуда попадает в фон экрана и в ленту недели.

> 🇬🇧 *A habit tracker for iPhone where every completed habit adds its color to your day: it pours out of
> the icon, fills the card, then tints the screen and the week strip. SwiftUI, Metal and SwiftData,
> no third-party dependencies. The interface and docs are in Russian.*

<p align="center">
  <a href="Docs/Screenshots"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="Docs/Screenshots/today-dark.webp">
    <img src="Docs/Screenshots/today-light.webp" width="24%" alt="Экран «Сегодня»: две привычки закрыты, две залиты цветом частично">
  </picture></a>
  <a href="Docs/Screenshots"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="Docs/Screenshots/complete-dark.webp">
    <img src="Docs/Screenshots/complete-light.webp" width="24%" alt="Закрытый день: все карточки и фон экрана в цвете">
  </picture></a>
  <a href="Docs/Screenshots"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="Docs/Screenshots/detail-dark.webp">
    <img src="Docs/Screenshots/detail-light.webp" width="24%" alt="Детали привычки: серия 21 день, статистика и карта за год">
  </picture></a>
  <a href="Docs/Screenshots"><picture>
    <source media="(prefers-color-scheme: dark)" srcset="Docs/Screenshots/editor-dark.webp">
    <img src="Docs/Screenshots/editor-light.webp" width="24%" alt="Редактор: название, цвет, иконка, цель на день и дни недели">
  </picture></a>
</p>

## Что умеет

* **Сегодня.** Отметка в одно касание, цель до 20 раз в день, серия. Касание по закрытой привычке снимает последнюю отметку.
* **Лента недели.** Прогресс каждого дня. Забытую отметку можно поставить задним числом.
* **Детали.** Текущая и лучшая серия, процент за 30 дней, карта выполнения за год.
* **Редактор.** 8 цветов, 30 иконок, цель на день и дни недели.
* **Доступность.** Светлая и тёмная темы, Dynamic Type, VoiceOver, «Уменьшение движения», оба экрана iPhone Duo.

Данные хранятся только на устройстве.

## Как сделано

* **Заливка.** [`PourCard`](Modules/RitualUI/Sources/Pour/PourCard.swift) рисует содержимое карточки дважды:
  обычным цветом и тёмным под маской заливки. Поэтому текст меняет цвет ровно по кромке,
  а сама кромка ([`PourShape`](Modules/RitualUI/Sources/Pour/PourShape.swift)) волнуется, пока цвет течёт.
* **Рябь.** Когда привычка закрыта, от круга отметки расходится волна: шейдер
  [`Ripple.metal`](Modules/RitualUI/Sources/Ripple/Ripple.metal) смещает пиксели карточки и подсвечивает гребень.
* **Цвет дня.** Фон [`Aurora`](Modules/RitualUI/Sources/Components/Aurora.swift) — `MeshGradient` из цветов
  выполненных привычек.
* **Карта за год.** [`Heatmap`](Modules/RitualUI/Sources/Components/Heatmap.swift) — один `Canvas` вместо сотен вью.
* **Хранение.** Экраны читают из памяти значения, которые держит
  [`HabitStore`](Modules/RitualCore/Sources/Storage/HabitStore.swift); SwiftData отвечает только за хранение.
* **Дни без часовых поясов.** [`Day`](Modules/RitualCore/Sources/Calendar/Day.swift) — это номер дня, а не `Date`:
  отметка не съезжает при перелёте и переводе часов.

## Запуск

Нужны **Xcode 27.2** или новее и [mise](https://mise.jdx.dev): он поставит Tuist нужной версии.

```bash
git clone https://github.com/Az-Su/Ritual.git
cd Ritual
mise install
mise exec -- tuist generate
```

Tuist создаст проект и откроет Xcode. Выберите схему:

* **Ritual Demo** — полгода готовой истории, чтобы сразу увидеть интерфейс в деле;
* **Ritual** — пустое приложение, как после установки.

Если сборка остановится на `missing Metal Toolchain`, установите компонент Xcode:

```bash
xcodebuild -downloadComponent MetalToolchain
```

Для запуска на телефоне замените в [`Project.swift`](Project.swift) `DEVELOPMENT_TEAM` и `bundleId` на свои.

## Структура

```
Ritual/
├── App/                # экраны: сегодня, детали, редактор
├── Modules/
│   ├── RitualCore/     # привычки, серии, статистика, хранение и тесты
│   └── RitualUI/       # отступы, цвета, анимации, шейдеры, компоненты
└── Project.swift       # манифест Tuist
```

## Лицензия

[MIT](LICENSE)
