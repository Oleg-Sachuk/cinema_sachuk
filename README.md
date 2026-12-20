# Кінотеатр: роутинг і навігація у Flutter

Практична робота 7, **варіант 4: Кінотеатр**.

Застосунок для перегляду афіші й купівлі квитків. Навігацію побудовано на `go_router` 17.x. Уся навігація між екранами йде через `GoRouter`, прямий `Navigator.push` не використовується (`Navigator.of(...).pop` лише закриває діалог). Дані тестові й зберігаються в пам'яті.

Функціональність:
- **Вкладки:** «Афіша», «Мої квитки», «Профіль» (`StatefulShellRoute.indexedStack`, стан кожної вкладки зберігається).
- **Афіша:** фільми на обрану дату (дата в параметрі запиту `?date=`). Сторінка фільму показує розклад сеансів.
- **Купівля квитків і «Мої квитки»:** доступні лише після входу.
- **Схема залу:** екран вибору місць повертає список обраних місць на екран сеансу.
- **Розділ `/admin`:** доступний лише адміністратору.

## Запуск

```bash
git clone https://github.com/Oleg-Sachuk/cinema_sachuk.git
cd cinema_sachuk
flutter pub get
flutter run
```

Перевірка:

```bash
flutter analyze
flutter test
```

Для входу є дві кнопки: «Увійти як глядач» (звичайний користувач) і «Увійти як адміністратор».

## Структура

```
lib/
├── main.dart                  # MaterialApp.router, router звільняється в dispose()
├── router.dart                # GoRouter: дерево маршрутів, guard, errorBuilder
├── models/
│   ├── movie.dart             # Movie, Session
│   ├── movies_data.dart       # тестові фільми, findMovie(id)
│   ├── ticket.dart            # Ticket
│   └── app_user.dart          # AppUser (ім'я, роль адміністратора)
├── state/
│   └── app_state.dart         # AuthState і TicketsState (ChangeNotifier)
└── screens/
    ├── home_shell.dart        # нижня навігація, обробка «Назад»
    ├── movies_screen.dart     # афіша за датою
    ├── movie_screen.dart      # фільм і сеанси
    ├── session_screen.dart    # сеанс, обрані місця, купівля
    ├── seats_screen.dart      # схема залу, PopScope
    ├── tickets_screen.dart    # мої квитки
    ├── profile_screen.dart    # профіль, вхід і вихід
    ├── login_screen.dart      # вхід, повернення на адресу from
    ├── admin_screen.dart      # адмінка
    └── not_found_screen.dart  # екран невідомої адреси
```

## Карта маршрутів

| Шлях | Екран | Вкладка | Захист |
|---|---|---|---|
| `/` | перенаправлення на `/movies` | — | — |
| `/movies?date=РРРР-ММ-ДД` | `MoviesScreen` | Афіша | — |
| `/movies/:movieId` | `MovieScreen` | Афіша | — |
| `/movies/:movieId/session/:sessionId` | `SessionScreen` | Афіша | потрібен вхід |
| `/movies/:movieId/session/:sessionId/seats` | `SeatsScreen` | поверх нижньої панелі (`parentNavigatorKey`) | потрібен вхід |
| `/tickets` | `TicketsScreen` | Мої квитки | потрібен вхід |
| `/profile` | `ProfileScreen` | Профіль | — |
| `/login?from=...` | `LoginScreen` | Профіль | — |
| `/admin` | `AdminScreen` | Профіль | вхід і роль адміністратора |
| будь-яка інша адреса | `NotFoundScreen` (`errorBuilder`) | — | — |

## Як реалізовано обов'язкові механізми

1. **Нижня навігація:** `StatefulShellRoute.indexedStack` з трьома гілками. Кожна вкладка має свій стек, тому відкритий фільм залишається на місці після переходу в іншу вкладку й назад.
2. **Параметри:**
   - **шляху:** `:movieId`, `:sessionId`;
   - **запиту:** `date`, `from`.

   Сторінка фільму не залежить від `extra`: дані шукаються за `movieId` через `findMovie`.
3. **Guard:** `redirect` разом із `refreshListenable: auth` розрізняє два рівні доступу.
   - **Гість:** на захищеній адресі його перенаправляє на `/login?from=<адреса>`. Після входу він автоматично повертається туди, куди йшов.
   - **Звичайний користувач на `/admin`:** його перенаправляє на `/movies`.
4. **Повернення результату:** `SessionScreen` викликає `context.push<List<String>>('.../seats')`, `SeatsScreen` повертає місця через `context.pop(selected)`, і вони з'являються на екрані сеансу.
5. **PopScope:** якщо на схемі залу вже обрано місця, вихід «Назад» показує діалог «Вийти без збереження?». Вийти можна лише після підтвердження.
6. **errorBuilder:** невідома адреса відкриває `NotFoundScreen`.
7. **Deep link:** власна схема `cinema://app/movies/<id>`.
   - **Android:** `intent-filter` з `android:scheme="cinema"` і `android:host="app"` в `android/app/src/main/AndroidManifest.xml`.
   - **iOS:** `CFBundleURLSchemes` = `cinema` і `FlutterDeepLinkingEnabled` в `ios/Runner/Info.plist`.

## Перевірка deep link

Android (емулятор або пристрій, застосунок встановлено):

```bash
adb shell am start -a android.intent.action.VIEW -d "cinema://app/movies/m3" com.example.cinema_sachuk
```

iOS Simulator:

```bash
xcrun simctl openurl booted "cinema://app/movies/m3"
```

Інші адреси для перевірки:

```bash
adb shell am start -a android.intent.action.VIEW -d "cinema://app/movies?date=2026-12-14" com.example.cinema_sachuk
adb shell am start -a android.intent.action.VIEW -d "cinema://app/tickets" com.example.cinema_sachuk   # гість потрапляє на вхід
adb shell am start -a android.intent.action.VIEW -d "cinema://app/unknown" com.example.cinema_sachuk   # екран помилки
```

Deep link до фільму відкриває вкладку «Афіша» з фільмом навіть тоді, коли застосунок був на іншій вкладці.

Id фільмів: `m1` «Останній рейс», `m2` «Дорога додому», `m3` «Зоряний десант», `m4` «Кіт і детектив», `m5` «Сміх до сліз», `m6` «Тінь у місті».

## Що показати

| Обрані місця повертаються на екран сеансу | Вихід зі схеми залу з обраними місцями |
|---|---|
| ![Схема залу](docs/seats.png) ![Сеанс з місцями](docs/session.png) | ![PopScope](docs/popscope.png) |

| `/admin` для адміністратора | `/admin` для звичайного користувача (перенаправлення на афішу) | Deep link до фільму з іншої вкладки |
|---|---|---|
| ![Адмін](docs/admin.png) | ![Звичайний користувач](docs/admin_user.png) | ![Deep link](docs/deeplink.png) |

## Тести

`test/widget_test.dart` перевіряє:
- старт на вкладці «Афіша»;
- екран помилки для невідомої адреси;
- перехід гостя на вхід і повернення назад;
- заборону `/admin` для звичайного користувача;
- відкриття фільму за параметром шляху;
- збереження стану вкладок після входу.

## Труднощі та їх розв'язання

1. **Схема залу під нижньою панеллю.** Спочатку маршрут вибору місць відкривався всередині вкладки, і нижня панель залишалася видимою. Розв'язання: `parentNavigatorKey: rootNavigatorKey`, тож екран відкривається поверх оболонки.
2. **Повернення після входу.** Після `context.go('/login')` губилася адреса, куди йшов користувач. Розв'язання: `redirect` додає повну адресу в параметр `from`, а після входу виконується `context.go(from)`. `refreshListenable: auth` перезапускає guard, коли змінюється стан входу.
3. **Два рівні доступу.** Гостя треба відправляти на вхід, а звичайного користувача з `/admin` на афішу, без зациклення перенаправлень. Розв'язання: перевірки в `guard` йдуть по черзі (спершу вхід, потім роль), і для `/login` зроблено окреме правило.
4. **Кнопка «Назад» на вкладках.** Системна кнопка «Назад» на вкладках «Мої квитки» і «Профіль» закривала застосунок. Розв'язання: `PopScope` у `HomeShell` повертає користувача на «Афішу», а з адмінки на «Профіль».
5. **Дата сеансу.** Після переходу до фільму й сеансу губилася обрана дата. Розв'язання: дата передається параметром `?date=` по всьому ланцюжку маршрутів.

## 🤖 Декларація використання ШІ

- **Інструмент:** Claude (Anthropic).
- **Мета використання:** прискорення дебагу. ШІ допомагав швидше знаходити причини помилок навігації: зациклення `redirect`, неправильне повернення після входу, екран вибору місць під нижньою панеллю.
- **Приклади запитів:**
  - «Чому після входу GoRouter не повертає на сторінку, з якої було перенаправлення?»
  - «Як відкрити маршрут усередині StatefulShellRoute поверх нижньої навігації?»
- **Що увійшло до роботи:** готовий згенерований код до роботи не увійшов. Використано лише пояснення причин помилок і поради, де шукати проблему.
- **Власне доопрацювання:** маршрути, guard, екрани, налаштування deep link і тести написано самостійно. Виправлення перевірено вручну на пристрої, командами `adb`, а також `flutter analyze` і `flutter test`.
