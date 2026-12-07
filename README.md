# Практическая работа №10. Анатомия и архитектура проекта во Flutter

Каждое задание решено отдельной программой: код лежит в своём файле, а файл помещён в папку этого задания. Ниже для каждого задания приведены его номер, название, путь к файлу и полный код.

## Как пользоваться

- Папки `topic_N/` содержат задания тем 1–5 (номера 1.1–5.5), папки `block_N/` содержат 50 смешанных заданий (по 10 в блоке). Имя папки задания состоит из его номера и краткого названия.
- В папке обычно один файл. Несколько файлов в папке только там, где решение по смыслу состоит из нескольких частей (пакет и приложение, слои архитектуры, Android и iOS, `pubspec.yaml` и код).
- Файлы YAML, Gradle, XML и Info.plist копируются на своё место в проекте Flutter. Консольные Dart-программы запускаются командой `dart run <файл>.dart`, приложения Flutter — командой `flutter run -t <файл>.dart`.
- Программы, использующие пакеты (`dio`, `flutter_svg`, `go_router` и другие), требуют добавить их в `pubspec.yaml` командой `flutter pub add <пакет>`.
- Файлы ресурсов (картинки, шрифты, видео, звуки) в архив не входят.
- Код без комментариев и без пустых строк; исключения только там, где комментарий является самим решением: задание 36 блока 4 (документационные комментарии `///` требует правило `public_member_api_docs`) и задание 40 блока 4 (директива `// ignore:`).

## Содержание

- Тема 1. pubspec.yaml и ресурсы
  - Задание 1.1. Регистрация каталога иконок
  - Задание 1.2. Управление версиями: 2.4.1+35
  - Задание 1.3. Подключение двух начертаний шрифта Montserrat
  - Задание 1.4. Локальная зависимость (path dependency)
  - Задание 1.5. Анализ pubspec.lock: транзитивные зависимости dio
- Тема 2. Архитектура каталога lib/
  - Задание 2.1. Каркас структуры Feature-first для фичи profile
  - Задание 2.2. Модуль ядра: константы API в api_constants.dart
  - Задание 2.3. Изоляция темы: класс AppTheme
  - Задание 2.4. Приватные виджеты экрана в presentation/widgets/
  - Задание 2.5. Barrel-файл auth.dart с публичными контрактами фичи
- Тема 3. Нативные каталоги android/ и ios/
  - Задание 3.1. Смена идентификатора пакета Android
  - Задание 3.2. Доступ к сети в AndroidManifest
  - Задание 3.3. Ограничение минимальной версии Android (minSdk 24)
  - Задание 3.4. Описание разрешения iOS: NSPhotoLibraryUsageDescription
  - Задание 3.5. Генерация иконок через flutter_launcher_icons
- Тема 4. analysis_options.yaml и линтер
  - Задание 4.1. Включение правила prefer_const_constructors
  - Задание 4.2. Защита от сырых типов (strict-raw-types)
  - Задание 4.3. Блокировка print: avoid_print и debugPrint
  - Задание 4.4. Исключение служебных папок: сгенерированные локализации
  - Задание 4.5. Проверка проекта через flutter analyze
- Тема 5. Окружения и тестирование
  - Задание 5.1. Раздельные точки входа main_dev и main_prod
  - Задание 5.2. Чтение ключа API через String.fromEnvironment
  - Задание 5.3. Первый Unit-тест: стоимость корзины
  - Задание 5.4. Виджет-тест экрана: текст и tester.tap()
  - Задание 5.5. Запуск тестов с покрытием кода
- Блок 1 (задания 1–10). Ресурсы, зависимости, версионирование
  - Блок 1. Задание 1. Каталог масштабируемых изображений (Density-aware)
  - Блок 1. Задание 2. Шрифт с начертаниями italic и normal
  - Блок 1. Задание 3. Шрифт из локального пакета проекта
  - Блок 1. Задание 4. Подключение видеофайла в ассеты (фон экрана авторизации)
  - Блок 1. Задание 5. Пакетирование звуковых эффектов: папка assets/audio/
  - Блок 1. Задание 6. Поиск неиспользуемых зависимостей
  - Блок 1. Задание 7. Переопределение зависимостей (dependency_overrides)
  - Блок 1. Задание 8. Внедрение векторных SVG-ассетов (flutter_svg)
  - Блок 1. Задание 9. Загрузка тестового JSON-файла через rootBundle
  - Блок 1. Задание 10. Версионирование для RuStore и Google Play: versionCode по таймстемпу
- Блок 2 (задания 11–20). Архитектура и ядро приложения
  - Блок 2. Задание 11. Иерархия фичи корзины покупок (cart)
  - Блок 2. Задание 12. Слой данных (Data Layer): datasources, models, repositories
  - Блок 2. Задание 13. Слой бизнес-логики (Domain Layer): entities, repositories, usecases
  - Блок 2. Задание 14. Модуль сетевого клиента: клиент, перехватчик токенов, таймауты
  - Блок 2. Задание 15. Модуль локального хранилища на базе flutter_secure_storage
  - Блок 2. Задание 16. Общие UI-компоненты: кнопки, диалоги, поля ввода, шиммеры
  - Блок 2. Задание 17. Организация локализации (l10n): l10n.yaml, app_ru.arb, app_en.arb
  - Блок 2. Задание 18. Менеджер маршрутизации: lib/core/router/app_router.dart (GoRouter)
  - Блок 2. Задание 19. Шина внедрения зависимостей: injection_container.dart (get_it)
  - Блок 2. Задание 20. Конфигурация логгера: debug, info, warning, error
- Блок 3 (задания 21–30). Нативная конфигурация Android и iOS
  - Блок 3. Задание 21. Настройка отображаемого имени приложения (Android и iOS)
  - Блок 3. Задание 22. Блокировка поворота экрана (портретная ориентация)
  - Блок 3. Задание 23. Права на геолокацию: Android и iOS
  - Блок 3. Задание 24. Сетевая безопасность: разрешение HTTP (cleartext) для локального сервера
  - Блок 3. Задание 25. Нативный сплэш-скрин: flutter_native_splash
  - Блок 3. Задание 26. Глубокие ссылки: схема myapp://
  - Блок 3. Задание 27. Динамические цвета Android 12+ (Monet): тема Material3.DayNight
  - Блок 3. Задание 28. Файл конфигурации CocoaPods: platform :ios, 13.0
  - Блок 3. Задание 29. ProGuard: обфускация и сжатие кода при релизной сборке
  - Блок 3. Задание 30. Ключи подписи (Keystore): key.properties без попадания паролей в Git
- Блок 4 (задания 31–40). Правила линтера и качество кода
  - Блок 4. Задание 31. Набор правил Very Good Analysis
  - Блок 4. Задание 32. Запрет пустых блоков catch (empty_catches) и логирование исключений
  - Блок 4. Задание 33. Контроль длины строк (lines_longer_than_80_chars)
  - Блок 4. Задание 34. Сортировка импортов (directives_ordering)
  - Блок 4. Задание 35. Запрет использования BuildContext после асинхронных пауз
  - Блок 4. Задание 36. Документирование публичного API (public_member_api_docs)
  - Блок 4. Задание 37. Контроль именования файлов (file_names)
  - Блок 4. Задание 38. Запрет мутации параметров: неизменяемость аргументов
  - Блок 4. Задание 39. Предотвращение утечек: dispose() у AnimationController
  - Блок 4. Задание 40. Подавление предупреждения линтера на строке: // ignore
- Блок 5 (задания 41–50). Сборка, CI и аудит проекта
  - Блок 5. Задание 41. Flavors в Android Gradle: dev и prod с суффиксом .dev
  - Блок 5. Задание 42. Схемы сборки Xcode: RunnerDev и RunnerProd
  - Блок 5. Задание 43. Раздельные иконки Dev и Prod: лента «DEV»
  - Блок 5. Задание 44. Git pre-commit hook: flutter analyze и flutter test
  - Блок 5. Задание 45. Сборка релизных артефактов: APK и App Bundle
  - Блок 5. Задание 46. GitHub Actions: автотестирование Pull Request в ветку main
  - Блок 5. Задание 47. Общий код в локальном пакете packages/ui_components
  - Блок 5. Задание 48. Переменные окружения через .env и flutter_dotenv
  - Блок 5. Задание 49. Генерация карты зависимостей проекта (граф модулей)
  - Блок 5. Задание 50. Итоговый аудит структуры крупного проекта

## Тема 1. pubspec.yaml и ресурсы

### Задание 1.1. Регистрация каталога иконок

Файл `topic_1/1_1_register_icons_dir/pubspec.yaml`:

```yaml
name: icons_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  assets:
    - assets/icons/
```

### Задание 1.2. Управление версиями: 2.4.1+35

Файл `topic_1/1_2_app_version/explain_version.dart`:

```dart
void main() {
const pubspecLine = 'version: 2.4.1+35';
final full = pubspecLine.split(':')[1].trim();
final parts = full.split('+');
print('Полная версия: $full');
print('Version Name (видит пользователь): ${parts[0]}');
print('Build Number / Version Code (для магазина): ${parts[1]}');
print('Version Name описывает релиз для людей, Build Number обязан расти с каждой загрузкой в магазин');
}
```

### Задание 1.3. Подключение двух начертаний шрифта Montserrat

Файл `topic_1/1_3_montserrat_fonts/pubspec.yaml`:

```yaml
name: fonts_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  fonts:
    - family: Montserrat
      fonts:
        - asset: assets/fonts/Montserrat-Regular.ttf
          weight: 400
        - asset: assets/fonts/Montserrat-SemiBold.ttf
          weight: 600
```

### Задание 1.4. Локальная зависимость (path dependency)

Файл `topic_1/1_4_path_dependency/my_app/pubspec.yaml`:

```yaml
name: my_app
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  core_kit:
    path: ../packages/core_kit
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `topic_1/1_4_path_dependency/my_app/lib/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:core_kit/core_kit.dart';
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'core_kit',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('core_kit')), body: Center(child: Text('${greet('студент')}\n${PriceFormatter.rub(1999.5)}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 24)))),
);
}
}
```

Файл `topic_1/1_4_path_dependency/packages/core_kit/pubspec.yaml`:

```yaml
name: core_kit
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
```

Файл `topic_1/1_4_path_dependency/packages/core_kit/lib/core_kit.dart`:

```dart
String greet(String name) => 'Привет, $name!';
class PriceFormatter {
const PriceFormatter._();
static String rub(double value) => '${value.toStringAsFixed(2)} ₽';
}
```

### Задание 1.5. Анализ pubspec.lock: транзитивные зависимости dio

Файл `topic_1/1_5_transitive_dependencies/transitive_deps.dart`:

```dart
import 'dart:convert';
import 'dart:io';
Future<void> main(List<String> args) async {
final target = args.isEmpty ? 'dio' : args.first;
final result = await Process.run('flutter', ['pub', 'deps', '--json'], runInShell: true);
if (result.exitCode != 0) {
stderr.write(result.stderr);
exit(result.exitCode);
}
final data = jsonDecode(result.stdout as String) as Map<String, dynamic>;
final packages = (data['packages'] as List<dynamic>).cast<Map<String, dynamic>>();
final byName = <String, Map<String, dynamic>>{for (final item in packages) item['name'] as String: item};
final root = byName[data['root']];
final direct = ((root?['dependencies'] as List<dynamic>?) ?? <dynamic>[]).cast<String>().toSet();
final package = byName[target];
if (package == null) {
print('Пакет $target не найден');
return;
}
print('$target ${package['version']} зависит от:');
for (final name in (package['dependencies'] as List<dynamic>).cast<String>()) {
print('  $name ${byName[name]?['version']} ${direct.contains(name) ? '(прямая)' : '(транзитивная)'}');
}
}
```


## Тема 2. Архитектура каталога lib/

### Задание 2.1. Каркас структуры Feature-first для фичи profile

Файл `topic_2/2_1_feature_skeleton/create_feature.dart`:

```dart
import 'dart:io';
void main(List<String> args) {
final feature = args.isEmpty ? 'profile' : args.first;
final root = args.length > 1 ? args[1] : 'lib/features';
for (final layer in ['data', 'domain', 'presentation']) {
final dir = Directory('$root/$feature/$layer')..createSync(recursive: true);
File('${dir.path}/.gitkeep').writeAsStringSync('');
print('Создано: ${dir.path}');
}
}
```

### Задание 2.2. Модуль ядра: константы API в api_constants.dart

Файл `topic_2/2_2_api_constants/api_constants.dart`:

```dart
import 'package:flutter/material.dart';
class ApiConstants {
const ApiConstants._();
static const String baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'https://dev.api.store.ru');
static const String apiKey = String.fromEnvironment('API_KEY', defaultValue: 'dev-key');
static const String products = '/v1/products';
static const String login = '/v1/auth/login';
static const String orders = '/v1/orders';
static String productById(int id) => '$products/$id';
}
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Константы API',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('Константы API')), body: ListView(children: [const ListTile(title: Text('baseUrl'), subtitle: Text(ApiConstants.baseUrl)), const ListTile(title: Text('products'), subtitle: Text(ApiConstants.products)), const ListTile(title: Text('login'), subtitle: Text(ApiConstants.login)), ListTile(title: const Text('productById(7)'), subtitle: Text(ApiConstants.productById(7)))])),
);
}
}
```

### Задание 2.3. Изоляция темы: класс AppTheme

Файл `topic_2/2_3_app_theme/app_theme.dart`:

```dart
import 'package:flutter/material.dart';
class AppTheme {
const AppTheme._();
static ThemeData light() => ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), useMaterial3: true);
static ThemeData dark() => ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark), useMaterial3: true);
}
void main() => runApp(const ThemeApp());
class ThemeApp extends StatelessWidget {
const ThemeApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
theme: AppTheme.light(),
darkTheme: AppTheme.dark(),
themeMode: ThemeMode.system,
home: Scaffold(
appBar: AppBar(title: const Text('AppTheme')),
body: Center(child: FilledButton(onPressed: () {}, child: const Text('Тема следует за системой'))),
),
);
}
}
```

### Задание 2.4. Приватные виджеты экрана в presentation/widgets/

Файл `topic_2/2_4_private_widgets/catalog_page.dart`:

```dart
import 'package:flutter/material.dart';
class ProductTile extends StatelessWidget {
const ProductTile({super.key, required this.title, required this.price});
final String title;
final double price;
@override
Widget build(BuildContext context) {
return ListTile(leading: const Icon(Icons.shopping_bag), title: Text(title), trailing: Text('${price.toStringAsFixed(0)} ₽'));
}
}
class CatalogPage extends StatelessWidget {
const CatalogPage({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Каталог')),
body: ListView(children: const [ProductTile(title: 'Наушники', price: 4990), ProductTile(title: 'Клавиатура', price: 3590), ProductTile(title: 'Мышь', price: 1290)]),
);
}
}
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: CatalogPage()));
```

### Задание 2.5. Barrel-файл auth.dart с публичными контрактами фичи

Файл `topic_2/2_5_barrel_file/lib/features/auth/domain/entities/user.dart`:

```dart
class User {
const User({required this.id, required this.email});
final int id;
final String email;
}
```

Файл `topic_2/2_5_barrel_file/lib/features/auth/domain/repositories/auth_repository.dart`:

```dart
import '../entities/user.dart';
abstract class AuthRepository {
Future<User> login(String email, String password);
Future<void> logout();
}
```

Файл `topic_2/2_5_barrel_file/lib/features/auth/presentation/pages/login_page.dart`:

```dart
import 'package:flutter/material.dart';
class LoginPage extends StatelessWidget {
const LoginPage({super.key});
@override
Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Вход')), body: const Center(child: Text('Экран входа')));
}
```

Файл `topic_2/2_5_barrel_file/lib/features/auth/auth.dart`:

```dart
export 'domain/entities/user.dart';
export 'domain/repositories/auth_repository.dart';
export 'presentation/pages/login_page.dart';
```


## Тема 3. Нативные каталоги android/ и ios/

### Задание 3.1. Смена идентификатора пакета Android

Файл `topic_3/3_1_application_id/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
```

### Задание 3.2. Доступ к сети в AndroidManifest

Файл `topic_3/3_2_internet_permission/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<uses-permission android:name="android.permission.INTERNET"/>
<application
android:label="my_app"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

### Задание 3.3. Ограничение минимальной версии Android (minSdk 24)

Файл `topic_3/3_3_min_sdk_24/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = 24
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
```

### Задание 3.4. Описание разрешения iOS: NSPhotoLibraryUsageDescription

Файл `topic_3/3_4_ios_photo_permission/Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
<key>CFBundleDevelopmentRegion</key>
<string>$(DEVELOPMENT_LANGUAGE)</string>
<key>CFBundleDisplayName</key>
<string>My App</string>
<key>CFBundleExecutable</key>
<string>$(EXECUTABLE_NAME)</string>
<key>CFBundleIdentifier</key>
<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
<key>CFBundleInfoDictionaryVersion</key>
<string>6.0</string>
<key>CFBundleName</key>
<string>my_app</string>
<key>CFBundlePackageType</key>
<string>APPL</string>
<key>CFBundleShortVersionString</key>
<string>$(FLUTTER_BUILD_NAME)</string>
<key>CFBundleSignature</key>
<string>????</string>
<key>CFBundleVersion</key>
<string>$(FLUTTER_BUILD_NUMBER)</string>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>
<key>UIMainStoryboardFile</key>
<string>Main</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Приложению нужен доступ к фотографиям, чтобы вы могли выбрать аватар профиля</string>
<key>UISupportedInterfaceOrientations</key>
<array>
<string>UIInterfaceOrientationPortrait</string>
<string>UIInterfaceOrientationLandscapeLeft</string>
<string>UIInterfaceOrientationLandscapeRight</string>
</array>
<key>UIViewControllerBasedStatusBarAppearance</key>
<false/>
<key>CADisableMinimumFrameDurationOnPhone</key>
<true/>
<key>UIApplicationSupportsIndirectInputEvents</key>
<true/>
</dict>
</plist>
```

### Задание 3.5. Генерация иконок через flutter_launcher_icons

Файл `topic_3/3_5_launcher_icons/pubspec.yaml`:

```yaml
name: icons_app
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  flutter_launcher_icons: ^0.14.1
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icons/app_icon.png"
  adaptive_icon_background: "#FFFFFF"
  adaptive_icon_foreground: "assets/icons/app_icon_fg.png"
  remove_alpha_ios: true
flutter:
  uses-material-design: true
  assets:
    - assets/icons/
```


## Тема 4. analysis_options.yaml и линтер

### Задание 4.1. Включение правила prefer_const_constructors

Файл `topic_4/4_1_prefer_const/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    prefer_const_constructors: true
    prefer_const_declarations: true
```

Файл `topic_4/4_1_prefer_const/main.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Scaffold(body: Center(child: Text('Все виджеты с const')))));
```

### Задание 4.2. Защита от сырых типов (strict-raw-types)

Файл `topic_4/4_2_strict_raw_types/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
analyzer:
  language:
    strict-casts: true
    strict-inference: true
    strict-raw-types: true
```

Файл `topic_4/4_2_strict_raw_types/main.dart`:

```dart
import 'package:flutter/material.dart';
void main() {
final List<String> items = <String>[];
final Map<String, int> counters = <String, int>{};
items.add('товар');
counters['товар'] = items.length;
runApp(MaterialApp(home: Scaffold(body: Center(child: Text('$items $counters')))));
}
```

### Задание 4.3. Блокировка print: avoid_print и debugPrint

Файл `topic_4/4_3_avoid_print/main.dart`:

```dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
void logInfo(String message) => debugPrint('[INFO] $message');
void logError(String message, Object error) => debugPrint('[ERROR] $message: $error');
void main() {
logInfo('Приложение запущено');
runApp(const MaterialApp(home: Scaffold(body: Center(child: Text('Логирование через debugPrint')))));
}
```

Файл `topic_4/4_3_avoid_print/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    avoid_print: true
```

### Задание 4.4. Исключение служебных папок: сгенерированные локализации

Файл `topic_4/4_4_analyzer_exclude/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
analyzer:
  exclude:
    - "**/*.g.dart"
    - "**/*.freezed.dart"
    - "lib/l10n/generated/**"
    - "build/**"
```

Файл `topic_4/4_4_analyzer_exclude/l10n.yaml`:

```yaml
arb-dir: lib/l10n
template-arb-file: app_ru.arb
output-localization-file: app_localizations.dart
output-dir: lib/l10n/generated
```

### Задание 4.5. Проверка проекта через flutter analyze

Файл `topic_4/4_5_flutter_analyze/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
analyzer:
  exclude:
    - "**/*.g.dart"
    - "**/*.freezed.dart"
    - "build/**"
  language:
    strict-casts: true
    strict-inference: true
    strict-raw-types: true
linter:
  rules:
    prefer_const_constructors: true
    prefer_const_declarations: true
    avoid_print: true
    unawaited_futures: true
    always_declare_return_types: true
    cancel_subscriptions: true
    close_sinks: true
    prefer_final_locals: true
```


## Тема 5. Окружения и тестирование

### Задание 5.1. Раздельные точки входа main_dev и main_prod

Файл `topic_5/5_1_dev_prod_entrypoints/lib/app.dart`:

```dart
import 'package:flutter/material.dart';
class AppFlavor {
const AppFlavor({required this.name, required this.title});
final String name;
final String title;
static const dev = AppFlavor(name: 'dev', title: 'Store DEV');
static const prod = AppFlavor(name: 'prod', title: 'Store');
}
void runStore(AppFlavor flavor) {
WidgetsFlutterBinding.ensureInitialized();
runApp(StoreApp(flavor: flavor));
}
class StoreApp extends StatelessWidget {
const StoreApp({super.key, required this.flavor});
final AppFlavor flavor;
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: flavor.title,
home: Scaffold(appBar: AppBar(title: Text(flavor.title)), body: Center(child: Text('Окружение: ${flavor.name}'))),
);
}
}
```

Файл `topic_5/5_1_dev_prod_entrypoints/lib/main_dev.dart`:

```dart
import 'app.dart';
void main() => runStore(AppFlavor.dev);
```

Файл `topic_5/5_1_dev_prod_entrypoints/lib/main_prod.dart`:

```dart
import 'app.dart';
void main() => runStore(AppFlavor.prod);
```

### Задание 5.2. Чтение ключа API через String.fromEnvironment

Файл `topic_5/5_2_from_environment/env.dart`:

```dart
import 'package:flutter/material.dart';
class Env {
const Env._();
static const String apiKey = String.fromEnvironment('API_KEY', defaultValue: 'dev-key');
static const String baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'https://dev.api.store.ru');
}
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Параметры сборки',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('Параметры сборки')), body: Center(child: Text('API_KEY: ${Env.apiKey}\nBASE_URL: ${Env.baseUrl}', textAlign: TextAlign.center))),
);
}
}
```

### Задание 5.3. Первый Unit-тест: стоимость корзины

Файл `topic_5/5_3_unit_test_cart/cart_test.dart`:

```dart
import 'package:flutter_test/flutter_test.dart';
double cartTotal(List<double> prices) => prices.fold<double>(0, (sum, price) => sum + price);
void main() {
test('cartTotal складывает цены', () {
expect(cartTotal([100, 50.5, 49.5]), 200);
});
test('пустая корзина даёт ноль', () {
expect(cartTotal([]), 0);
});
}
```

### Задание 5.4. Виджет-тест экрана: текст и tester.tap()

Файл `topic_5/5_4_widget_test/home_screen_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
class HomeScreen extends StatefulWidget {
const HomeScreen({super.key});
@override
State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
int _count = 0;
@override
Widget build(BuildContext context) {
return Scaffold(
body: Center(child: Text('Счёт: $_count')),
floatingActionButton: FloatingActionButton(onPressed: () => setState(() => _count++), child: const Icon(Icons.add)),
);
}
}
void main() {
testWidgets('текст на экране и нажатие кнопки', (tester) async {
await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
expect(find.text('Счёт: 0'), findsOneWidget);
await tester.tap(find.byType(FloatingActionButton));
await tester.pump();
expect(find.text('Счёт: 1'), findsOneWidget);
});
}
```

### Задание 5.5. Запуск тестов с покрытием кода

Файл `topic_5/5_5_run_tests_coverage/run_tests.sh`:

```bash
#!/usr/bin/env bash
set -e
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
echo "Отчёт: coverage/html/index.html"
```


## Блок 1 (задания 1–10). Ресурсы, зависимости, версионирование

### Блок 1. Задание 1. Каталог масштабируемых изображений (Density-aware)

Файл `block_1/b01_density_assets/pubspec.yaml`:

```yaml
name: density_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  assets:
    - assets/images/
```

### Блок 1. Задание 2. Шрифт с начертаниями italic и normal

Файл `block_1/b02_italic_fonts/pubspec.yaml`:

```yaml
name: italic_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  fonts:
    - family: Brand
      fonts:
        - asset: assets/fonts/Brand-Regular.ttf
        - asset: assets/fonts/Brand-Italic.ttf
          style: italic
        - asset: assets/fonts/Brand-Bold.ttf
          weight: 700
```

### Блок 1. Задание 3. Шрифт из локального пакета проекта

Файл `block_1/b03_font_package/packages/ui_fonts/pubspec.yaml`:

```yaml
name: ui_fonts
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  fonts:
    - family: Brand
      fonts:
        - asset: assets/fonts/Brand-Regular.ttf
        - asset: assets/fonts/Brand-Bold.ttf
          weight: 700
```

Файл `block_1/b03_font_package/packages/ui_fonts/lib/ui_fonts.dart`:

```dart
import 'package:flutter/painting.dart';
class UiFonts {
const UiFonts._();
static const String family = 'Brand';
static const String package = 'ui_fonts';
static const TextStyle regular = TextStyle(fontFamily: family, package: package, fontSize: 22);
static const TextStyle bold = TextStyle(fontFamily: family, package: package, fontSize: 22, fontWeight: FontWeight.w700);
}
```

Файл `block_1/b03_font_package/app/pubspec.yaml`:

```yaml
name: font_app
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  ui_fonts:
    path: ../packages/ui_fonts
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `block_1/b03_font_package/app/lib/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:ui_fonts/ui_fonts.dart';
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Пакет шрифтов',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('Пакет шрифтов')), body: const Padding(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Шрифт из пакета ui_fonts', style: UiFonts.regular), Text('Жирное начертание', style: UiFonts.bold)]))),
);
}
}
```

### Блок 1. Задание 4. Подключение видеофайла в ассеты (фон экрана авторизации)

Файл `block_1/b04_video_asset/pubspec.yaml`:

```yaml
name: video_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  video_player: ^2.8.3
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  assets:
    - assets/video/login_bg.mp4
```

Файл `block_1/b04_video_asset/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: LoginScreen()));
class LoginScreen extends StatefulWidget {
const LoginScreen({super.key});
@override
State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
late final VideoPlayerController _controller;
bool _ready = false;
@override
void initState() {
super.initState();
_controller = VideoPlayerController.asset('assets/video/login_bg.mp4');
_controller.initialize().then((_) async {
await _controller.setLooping(true);
await _controller.setVolume(0);
await _controller.play();
if (mounted) setState(() => _ready = true);
}).catchError((Object error) {
debugPrint('Видео недоступно: $error');
});
}
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Scaffold(
body: Stack(
fit: StackFit.expand,
children: [
if (_ready) FittedBox(fit: BoxFit.cover, child: SizedBox(width: _controller.value.size.width, height: _controller.value.size.height, child: VideoPlayer(_controller))) else const ColoredBox(color: Colors.black87),
Center(
child: Card(
margin: const EdgeInsets.all(24),
child: Padding(
padding: const EdgeInsets.all(16),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
const TextField(decoration: InputDecoration(labelText: 'Логин')),
const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Пароль')),
const SizedBox(height: 12),
FilledButton(onPressed: () {}, child: const Text('Войти')),
],
),
),
),
),
],
),
);
}
}
```

### Блок 1. Задание 5. Пакетирование звуковых эффектов: папка assets/audio/

Файл `block_1/b05_audio_assets/pubspec.yaml`:

```yaml
name: audio_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  audioplayers: ^6.0.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  assets:
    - assets/audio/
```

Файл `block_1/b05_audio_assets/main.dart`:

```dart
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: ClickSoundScreen()));
class ClickSoundScreen extends StatefulWidget {
const ClickSoundScreen({super.key});
@override
State<ClickSoundScreen> createState() => _ClickSoundScreenState();
}
class _ClickSoundScreenState extends State<ClickSoundScreen> {
final AudioPlayer _player = AudioPlayer();
@override
void dispose() {
_player.dispose();
super.dispose();
}
Future<void> _click() async {
try {
await _player.play(AssetSource('audio/click.mp3'));
} catch (error) {
debugPrint('Не удалось воспроизвести звук: $error');
}
}
@override
Widget build(BuildContext context) {
return Scaffold(appBar: AppBar(title: const Text('Звук нажатия')), body: Center(child: FilledButton(onPressed: _click, child: const Text('Нажми меня'))));
}
}
```

### Блок 1. Задание 6. Поиск неиспользуемых зависимостей

Файл `block_1/b06_unused_dependencies/find_unused.dart`:

```dart
import 'dart:io';
void main() {
final deps = <String>[];
var section = '';
for (final line in File('pubspec.yaml').readAsLinesSync()) {
if (RegExp(r'^[a-z_]+:').hasMatch(line)) {
section = line.split(':').first;
continue;
}
final match = RegExp(r'^  ([a-z0-9_]+):').firstMatch(line);
if (match != null && section == 'dependencies') deps.add(match.group(1)!);
}
final used = <String>{};
final pattern = RegExp(r'import\s+.package:([a-z0-9_]+)/');
final files = Directory('lib').listSync(recursive: true).whereType<File>().where((file) => file.path.endsWith('.dart'));
for (final file in files) {
for (final match in pattern.allMatches(file.readAsStringSync())) {
used.add(match.group(1)!);
}
}
final unused = deps.where((name) => name != 'flutter' && name != 'cupertino_icons' && !used.contains(name)).toList();
print('Объявлено зависимостей: ${deps.length}, используется: ${used.length}');
if (unused.isEmpty) {
print('Неиспользуемых зависимостей нет');
} else {
print('Не используются: ${unused.join(', ')}');
print('Удалить: flutter pub remove ${unused.join(' ')}');
}
}
```

### Блок 1. Задание 7. Переопределение зависимостей (dependency_overrides)

Файл `block_1/b07_dependency_overrides/pubspec.yaml`:

```yaml
name: override_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  intl: ^0.19.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
dependency_overrides:
  intl: 0.19.0
flutter:
  uses-material-design: true
```

### Блок 1. Задание 8. Внедрение векторных SVG-ассетов (flutter_svg)

Файл `block_1/b08_svg_assets/pubspec.yaml`:

```yaml
name: svg_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  flutter_svg: ^2.0.10+1
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  assets:
    - assets/svg/
```

Файл `block_1/b08_svg_assets/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'SVG-ассеты',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('SVG-ассеты')), body: Center(child: SvgPicture.asset('assets/svg/logo.svg', width: 120, height: 120, semanticsLabel: 'Логотип'))),
);
}
}
```

### Блок 1. Задание 9. Загрузка тестового JSON-файла через rootBundle

Файл `block_1/b09_load_mock_json/main.dart`:

```dart
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
Future<List<Map<String, dynamic>>> loadMock() async {
try {
final raw = await rootBundle.loadString('assets/mock.json');
return (jsonDecode(raw) as List<dynamic>).cast<Map<String, dynamic>>();
} on FlutterError catch (error) {
debugPrint('Файл не найден в ассетах: $error');
} on FormatException catch (error) {
debugPrint('Некорректный JSON: $error');
} catch (error) {
debugPrint('Неожиданная ошибка: $error');
}
return <Map<String, dynamic>>[];
}
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MockScreen()));
class MockScreen extends StatelessWidget {
const MockScreen({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('mock.json')),
body: FutureBuilder<List<Map<String, dynamic>>>(
future: loadMock(),
builder: (context, snapshot) {
if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
final items = snapshot.data!;
if (items.isEmpty) return const Center(child: Text('Данные не загружены'));
return ListView(children: items.map((item) => ListTile(title: Text('${item['title']}'), trailing: Text('${item['price']} ₽'))).toList());
},
),
);
}
}
```

Файл `block_1/b09_load_mock_json/pubspec.yaml`:

```yaml
name: mock_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  assets:
    - assets/mock.json
```

Файл `block_1/b09_load_mock_json/mock.json`:

```json
[
{"id": 1, "title": "Наушники", "price": 4990},
{"id": 2, "title": "Клавиатура", "price": 3590},
{"id": 3, "title": "Мышь", "price": 1290}
]
```

### Блок 1. Задание 10. Версионирование для RuStore и Google Play: versionCode по таймстемпу

Файл `block_1/b10_version_code_timestamp/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = (System.currentTimeMillis() / 60000).toInt()
versionName = flutter.versionName
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
```

Файл `block_1/b10_version_code_timestamp/version_code.dart`:

```dart
void main() {
final code = DateTime.now().millisecondsSinceEpoch ~/ 60000;
const limit = 2100000000;
if (code > limit) {
print('versionCode $code превышает допустимый максимум $limit');
return;
}
print('versionCode по времени: $code');
print('Команда: flutter build appbundle --build-number=$code');
}
```


## Блок 2 (задания 11–20). Архитектура и ядро приложения

### Блок 2. Задание 11. Иерархия фичи корзины покупок (cart)

Файл `block_2/b11_cart_feature_tree/create_cart_feature.dart`:

```dart
import 'dart:io';
const Map<String, List<String>> layers = {
'data': ['datasources', 'models', 'repositories'],
'domain': ['entities', 'repositories', 'usecases'],
'presentation': ['pages', 'widgets', 'bloc'],
};
void main() {
const root = 'lib/features/cart';
layers.forEach((layer, folders) {
for (final folder in folders) {
final dir = Directory('$root/$layer/$folder')..createSync(recursive: true);
File('${dir.path}/.gitkeep').writeAsStringSync('');
}
});
final created = Directory(root).listSync(recursive: true).whereType<Directory>().map((dir) => dir.path).toList()..sort();
created.forEach(print);
}
```

### Блок 2. Задание 12. Слой данных (Data Layer): datasources, models, repositories

Файл `block_2/b12_cart_data_layer/lib/features/cart/domain/entities/cart_item.dart`:

```dart
class CartItem {
const CartItem({required this.id, required this.title, required this.price, this.quantity = 1});
final int id;
final String title;
final double price;
final int quantity;
double get total => price * quantity;
}
```

Файл `block_2/b12_cart_data_layer/lib/features/cart/domain/repositories/cart_repository.dart`:

```dart
import '../entities/cart_item.dart';
abstract class CartRepository {
Future<List<CartItem>> getItems();
Future<void> addItem(CartItem item);
}
```

Файл `block_2/b12_cart_data_layer/lib/features/cart/data/models/cart_item_model.dart`:

```dart
import '../../domain/entities/cart_item.dart';
class CartItemModel extends CartItem {
const CartItemModel({required super.id, required super.title, required super.price, super.quantity});
factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(id: json['id'] as int, title: json['title'] as String, price: (json['price'] as num).toDouble(), quantity: (json['quantity'] as int?) ?? 1);
factory CartItemModel.fromEntity(CartItem item) => CartItemModel(id: item.id, title: item.title, price: item.price, quantity: item.quantity);
Map<String, dynamic> toJson() => {'id': id, 'title': title, 'price': price, 'quantity': quantity};
}
```

Файл `block_2/b12_cart_data_layer/lib/features/cart/data/datasources/cart_remote_datasource.dart`:

```dart
import '../models/cart_item_model.dart';
abstract class CartRemoteDataSource {
Future<List<CartItemModel>> fetchCart();
}
class FakeCartRemoteDataSource implements CartRemoteDataSource {
@override
Future<List<CartItemModel>> fetchCart() async {
await Future<void>.delayed(const Duration(milliseconds: 200));
return const [CartItemModel(id: 1, title: 'Наушники', price: 4990), CartItemModel(id: 2, title: 'Мышь', price: 1290, quantity: 2)];
}
}
```

Файл `block_2/b12_cart_data_layer/lib/features/cart/data/datasources/cart_local_datasource.dart`:

```dart
import '../models/cart_item_model.dart';
class CartLocalDataSource {
final List<CartItemModel> _cache = <CartItemModel>[];
Future<List<CartItemModel>> read() async => List<CartItemModel>.unmodifiable(_cache);
Future<void> save(List<CartItemModel> items) async {
_cache
..clear()
..addAll(items);
}
}
```

Файл `block_2/b12_cart_data_layer/lib/features/cart/data/repositories/cart_repository_impl.dart`:

```dart
import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/cart_local_datasource.dart';
import '../datasources/cart_remote_datasource.dart';
import '../models/cart_item_model.dart';
class CartRepositoryImpl implements CartRepository {
CartRepositoryImpl({required this.remote, required this.local});
final CartRemoteDataSource remote;
final CartLocalDataSource local;
@override
Future<List<CartItem>> getItems() async {
try {
final items = await remote.fetchCart();
await local.save(items);
return items;
} catch (_) {
return local.read();
}
}
@override
Future<void> addItem(CartItem item) async {
final current = await local.read();
await local.save([...current, CartItemModel.fromEntity(item)]);
}
}
```

### Блок 2. Задание 13. Слой бизнес-логики (Domain Layer): entities, repositories, usecases

Файл `block_2/b13_cart_domain_layer/lib/features/cart/domain/entities/cart_item.dart`:

```dart
class CartItem {
const CartItem({required this.id, required this.title, required this.price, this.quantity = 1});
final int id;
final String title;
final double price;
final int quantity;
double get total => price * quantity;
}
```

Файл `block_2/b13_cart_domain_layer/lib/features/cart/domain/repositories/cart_repository.dart`:

```dart
import '../entities/cart_item.dart';
abstract class CartRepository {
Future<List<CartItem>> getItems();
Future<void> addItem(CartItem item);
}
```

Файл `block_2/b13_cart_domain_layer/lib/features/cart/domain/usecases/add_to_cart.dart`:

```dart
import '../entities/cart_item.dart';
import '../repositories/cart_repository.dart';
class AddToCart {
const AddToCart(this.repository);
final CartRepository repository;
Future<void> call(CartItem item) {
if (item.quantity <= 0) throw ArgumentError('Количество должно быть положительным');
return repository.addItem(item);
}
}
```

Файл `block_2/b13_cart_domain_layer/lib/features/cart/domain/usecases/get_cart_total.dart`:

```dart
import '../repositories/cart_repository.dart';
class GetCartTotal {
const GetCartTotal(this.repository);
final CartRepository repository;
Future<double> call() async {
final items = await repository.getItems();
return items.fold<double>(0, (sum, item) => sum + item.total);
}
}
```

### Блок 2. Задание 14. Модуль сетевого клиента: клиент, перехватчик токенов, таймауты

Файл `block_2/b14_core_network/lib/core/network/api_exception.dart`:

```dart
class ApiTimeout implements Exception {
const ApiTimeout(this.path);
final String path;
@override
String toString() => 'Таймаут запроса: $path';
}
class ApiFailure implements Exception {
const ApiFailure(this.statusCode, this.path);
final int statusCode;
final String path;
@override
String toString() => 'Ошибка $statusCode: $path';
}
```

Файл `block_2/b14_core_network/lib/core/network/request_interceptor.dart`:

```dart
import 'dart:io';
abstract class RequestInterceptor {
void onRequest(HttpClientRequest request);
}
```

Файл `block_2/b14_core_network/lib/core/network/token_interceptor.dart`:

```dart
import 'dart:io';
import 'request_interceptor.dart';
class TokenInterceptor implements RequestInterceptor {
const TokenInterceptor(this.tokenProvider);
final String? Function() tokenProvider;
@override
void onRequest(HttpClientRequest request) {
final token = tokenProvider();
if (token != null) request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
}
}
```

Файл `block_2/b14_core_network/lib/core/network/api_client.dart`:

```dart
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'api_exception.dart';
import 'request_interceptor.dart';
class ApiClient {
ApiClient({required this.baseUrl, this.timeout = const Duration(seconds: 10), List<RequestInterceptor>? interceptors}) : interceptors = interceptors ?? <RequestInterceptor>[];
final String baseUrl;
final Duration timeout;
final List<RequestInterceptor> interceptors;
Future<String> get(String path) async {
final client = HttpClient()..connectionTimeout = timeout;
try {
final request = await client.getUrl(Uri.parse('$baseUrl$path')).timeout(timeout);
for (final interceptor in interceptors) {
interceptor.onRequest(request);
}
final response = await request.close().timeout(timeout);
if (response.statusCode >= 400) throw ApiFailure(response.statusCode, path);
return await response.transform(utf8.decoder).join();
} on TimeoutException {
throw ApiTimeout(path);
} finally {
client.close(force: true);
}
}
}
```

### Блок 2. Задание 15. Модуль локального хранилища на базе flutter_secure_storage

Файл `block_2/b15_core_storage/lib/core/storage/secure_store.dart`:

```dart
abstract class SecureStore {
Future<void> write(String key, String value);
Future<String?> read(String key);
Future<void> delete(String key);
}
```

Файл `block_2/b15_core_storage/lib/core/storage/flutter_secure_store.dart`:

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'secure_store.dart';
class FlutterSecureStore implements SecureStore {
FlutterSecureStore() : _storage = const FlutterSecureStorage();
final FlutterSecureStorage _storage;
@override
Future<void> write(String key, String value) => _storage.write(key: key, value: value);
@override
Future<String?> read(String key) => _storage.read(key: key);
@override
Future<void> delete(String key) => _storage.delete(key: key);
}
```

Файл `block_2/b15_core_storage/lib/core/storage/memory_secure_store.dart`:

```dart
import 'secure_store.dart';
class MemorySecureStore implements SecureStore {
final Map<String, String> _data = <String, String>{};
@override
Future<void> write(String key, String value) async {
_data[key] = value;
}
@override
Future<String?> read(String key) async => _data[key];
@override
Future<void> delete(String key) async {
_data.remove(key);
}
}
```

### Блок 2. Задание 16. Общие UI-компоненты: кнопки, диалоги, поля ввода, шиммеры

Файл `block_2/b16_design_system/lib/core/ui/buttons/app_button.dart`:

```dart
import 'package:flutter/material.dart';
class AppButton extends StatelessWidget {
const AppButton({super.key, required this.label, required this.onPressed, this.loading = false});
final String label;
final VoidCallback onPressed;
final bool loading;
@override
Widget build(BuildContext context) {
return FilledButton(
onPressed: loading ? null : onPressed,
child: loading ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(label),
);
}
}
```

Файл `block_2/b16_design_system/lib/core/ui/inputs/app_text_field.dart`:

```dart
import 'package:flutter/material.dart';
class AppTextField extends StatelessWidget {
const AppTextField({super.key, required this.label, this.controller, this.obscure = false});
final String label;
final TextEditingController? controller;
final bool obscure;
@override
Widget build(BuildContext context) {
return TextField(controller: controller, obscureText: obscure, decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()));
}
}
```

Файл `block_2/b16_design_system/lib/core/ui/dialogs/app_dialog.dart`:

```dart
import 'package:flutter/material.dart';
Future<bool?> showAppDialog(BuildContext context, {required String title, required String message}) {
return showDialog<bool>(
context: context,
builder: (context) => AlertDialog(
title: Text(title),
content: Text(message),
actions: [
TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Отмена')),
FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Да')),
],
),
);
}
```

Файл `block_2/b16_design_system/lib/core/ui/loaders/shimmer_box.dart`:

```dart
import 'package:flutter/material.dart';
class ShimmerBox extends StatefulWidget {
const ShimmerBox({super.key, this.width = double.infinity, this.height = 16});
final double width;
final double height;
@override
State<ShimmerBox> createState() => _ShimmerBoxState();
}
class _ShimmerBoxState extends State<ShimmerBox> with SingleTickerProviderStateMixin {
late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();
@override
void dispose() {
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return AnimatedBuilder(
animation: _controller,
builder: (context, child) => Container(
width: widget.width,
height: widget.height,
decoration: BoxDecoration(
borderRadius: BorderRadius.circular(8),
gradient: LinearGradient(begin: Alignment(-1 + 2 * _controller.value, 0), end: Alignment(1 + 2 * _controller.value, 0), colors: [Colors.grey.shade300, Colors.grey.shade100, Colors.grey.shade300]),
),
),
);
}
}
```

### Блок 2. Задание 17. Организация локализации (l10n): l10n.yaml, app_ru.arb, app_en.arb

Файл `block_2/b17_l10n_setup/pubspec.yaml`:

```yaml
name: l10n_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  intl: ^0.19.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  generate: true
```

Файл `block_2/b17_l10n_setup/l10n.yaml`:

```yaml
arb-dir: lib/l10n
template-arb-file: app_ru.arb
output-localization-file: app_localizations.dart
output-dir: lib/l10n/generated
synthetic-package: false
nullable-getter: false
```

Файл `block_2/b17_l10n_setup/lib/l10n/app_ru.arb`:

```json
{
"@@locale": "ru",
"appTitle": "Магазин",
"cartItems": "{count, plural, one{{count} товар} few{{count} товара} many{{count} товаров} other{{count} товара}}",
"@cartItems": {"placeholders": {"count": {"type": "int"}}}
}
```

Файл `block_2/b17_l10n_setup/lib/l10n/app_en.arb`:

```json
{
"@@locale": "en",
"appTitle": "Store",
"cartItems": "{count, plural, one{{count} item} other{{count} items}}",
"@cartItems": {"placeholders": {"count": {"type": "int"}}}
}
```

### Блок 2. Задание 18. Менеджер маршрутизации: lib/core/router/app_router.dart (GoRouter)

Файл `block_2/b18_app_router/lib/core/router/app_router.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../screens/details_screen.dart';
import '../../screens/home_screen.dart';
final GoRouter appRouter = GoRouter(
initialLocation: '/',
errorBuilder: (context, state) => Scaffold(body: Center(child: Text('Маршрут не найден: ${state.uri}'))),
routes: [
GoRoute(path: '/', builder: (context, state) => const HomeScreen(), routes: [GoRoute(path: 'details/:id', builder: (context, state) => DetailsScreen(id: state.pathParameters['id'] ?? '?'))]),
],
);
```

Файл `block_2/b18_app_router/lib/screens/home_screen.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class HomeScreen extends StatelessWidget {
const HomeScreen({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(appBar: AppBar(title: const Text('Главная')), body: Center(child: FilledButton(onPressed: () => context.go('/details/42'), child: const Text('Открыть товар 42'))));
}
}
```

Файл `block_2/b18_app_router/lib/screens/details_screen.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
class DetailsScreen extends StatelessWidget {
const DetailsScreen({super.key, required this.id});
final String id;
@override
Widget build(BuildContext context) {
return Scaffold(appBar: AppBar(title: Text('Товар $id'), leading: BackButton(onPressed: () => context.go('/'))), body: Center(child: Text('Карточка товара $id')));
}
}
```

### Блок 2. Задание 19. Шина внедрения зависимостей: injection_container.dart (get_it)

Файл `block_2/b19_dependency_injection/lib/core/logging/app_logger.dart`:

```dart
import 'package:flutter/foundation.dart';
class AppLogger {
void info(String message) => debugPrint('[INFO] $message');
}
```

Файл `block_2/b19_dependency_injection/lib/services/product_service.dart`:

```dart
import '../core/logging/app_logger.dart';
class ProductService {
ProductService(this.logger);
final AppLogger logger;
List<String> products() {
logger.info('Запрошен список товаров');
return const ['Наушники', 'Клавиатура', 'Мышь'];
}
}
```

Файл `block_2/b19_dependency_injection/lib/core/di/injection_container.dart`:

```dart
import 'package:get_it/get_it.dart';
import '../../services/product_service.dart';
import '../logging/app_logger.dart';
final GetIt sl = GetIt.instance;
Future<void> initDependencies() async {
sl.registerLazySingleton<AppLogger>(AppLogger.new);
sl.registerLazySingleton<ProductService>(() => ProductService(sl<AppLogger>()));
}
```

### Блок 2. Задание 20. Конфигурация логгера: debug, info, warning, error

Файл `block_2/b20_logger_levels/lib/core/logging/log_level.dart`:

```dart
enum LogLevel { debug, info, warning, error }
```

Файл `block_2/b20_logger_levels/lib/core/logging/app_logger.dart`:

```dart
import 'package:flutter/foundation.dart';
import 'log_level.dart';
class AppLogger {
AppLogger({this.minLevel = LogLevel.debug});
final LogLevel minLevel;
final List<String> history = <String>[];
void log(LogLevel level, String message, {Object? error}) {
if (level.index < minLevel.index) return;
final line = '[${level.name.toUpperCase()}] $message${error == null ? '' : ' | $error'}';
history.add(line);
debugPrint(line);
}
void debug(String message) => log(LogLevel.debug, message);
void info(String message) => log(LogLevel.info, message);
void warning(String message) => log(LogLevel.warning, message);
void error(String message, {Object? error}) => log(LogLevel.error, message, error: error);
}
```


## Блок 3 (задания 21–30). Нативная конфигурация Android и iOS

### Блок 3. Задание 21. Настройка отображаемого имени приложения (Android и iOS)

Файл `block_3/b21_display_name/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<application
android:label="Мой Магазин"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

Файл `block_3/b21_display_name/Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
<key>CFBundleDevelopmentRegion</key>
<string>$(DEVELOPMENT_LANGUAGE)</string>
<key>CFBundleDisplayName</key>
<string>Мой Магазин</string>
<key>CFBundleExecutable</key>
<string>$(EXECUTABLE_NAME)</string>
<key>CFBundleIdentifier</key>
<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
<key>CFBundleInfoDictionaryVersion</key>
<string>6.0</string>
<key>CFBundleName</key>
<string>my_app</string>
<key>CFBundlePackageType</key>
<string>APPL</string>
<key>CFBundleShortVersionString</key>
<string>$(FLUTTER_BUILD_NAME)</string>
<key>CFBundleSignature</key>
<string>????</string>
<key>CFBundleVersion</key>
<string>$(FLUTTER_BUILD_NUMBER)</string>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>
<key>UIMainStoryboardFile</key>
<string>Main</string>
<key>UISupportedInterfaceOrientations</key>
<array>
<string>UIInterfaceOrientationPortrait</string>
<string>UIInterfaceOrientationLandscapeLeft</string>
<string>UIInterfaceOrientationLandscapeRight</string>
</array>
<key>UIViewControllerBasedStatusBarAppearance</key>
<false/>
<key>CADisableMinimumFrameDurationOnPhone</key>
<true/>
<key>UIApplicationSupportsIndirectInputEvents</key>
<true/>
</dict>
</plist>
```

### Блок 3. Задание 22. Блокировка поворота экрана (портретная ориентация)

Файл `block_3/b22_portrait_only/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<application
android:label="my_app"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize"
android:screenOrientation="portrait">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

Файл `block_3/b22_portrait_only/Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
<key>CFBundleDevelopmentRegion</key>
<string>$(DEVELOPMENT_LANGUAGE)</string>
<key>CFBundleDisplayName</key>
<string>My App</string>
<key>CFBundleExecutable</key>
<string>$(EXECUTABLE_NAME)</string>
<key>CFBundleIdentifier</key>
<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
<key>CFBundleInfoDictionaryVersion</key>
<string>6.0</string>
<key>CFBundleName</key>
<string>my_app</string>
<key>CFBundlePackageType</key>
<string>APPL</string>
<key>CFBundleShortVersionString</key>
<string>$(FLUTTER_BUILD_NAME)</string>
<key>CFBundleSignature</key>
<string>????</string>
<key>CFBundleVersion</key>
<string>$(FLUTTER_BUILD_NUMBER)</string>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>
<key>UIMainStoryboardFile</key>
<string>Main</string>
<key>UISupportedInterfaceOrientations</key>
<array>
<string>UIInterfaceOrientationPortrait</string>
</array>
<key>UIViewControllerBasedStatusBarAppearance</key>
<false/>
<key>CADisableMinimumFrameDurationOnPhone</key>
<true/>
<key>UIApplicationSupportsIndirectInputEvents</key>
<true/>
</dict>
</plist>
```

### Блок 3. Задание 23. Права на геолокацию: Android и iOS

Файл `block_3/b23_location_permissions/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
<application
android:label="my_app"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

Файл `block_3/b23_location_permissions/Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
<key>CFBundleDevelopmentRegion</key>
<string>$(DEVELOPMENT_LANGUAGE)</string>
<key>CFBundleDisplayName</key>
<string>My App</string>
<key>CFBundleExecutable</key>
<string>$(EXECUTABLE_NAME)</string>
<key>CFBundleIdentifier</key>
<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
<key>CFBundleInfoDictionaryVersion</key>
<string>6.0</string>
<key>CFBundleName</key>
<string>my_app</string>
<key>CFBundlePackageType</key>
<string>APPL</string>
<key>CFBundleShortVersionString</key>
<string>$(FLUTTER_BUILD_NAME)</string>
<key>CFBundleSignature</key>
<string>????</string>
<key>CFBundleVersion</key>
<string>$(FLUTTER_BUILD_NUMBER)</string>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>
<key>UIMainStoryboardFile</key>
<string>Main</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Геопозиция нужна для поиска ближайших магазинов</string>
<key>UISupportedInterfaceOrientations</key>
<array>
<string>UIInterfaceOrientationPortrait</string>
<string>UIInterfaceOrientationLandscapeLeft</string>
<string>UIInterfaceOrientationLandscapeRight</string>
</array>
<key>UIViewControllerBasedStatusBarAppearance</key>
<false/>
<key>CADisableMinimumFrameDurationOnPhone</key>
<true/>
<key>UIApplicationSupportsIndirectInputEvents</key>
<true/>
</dict>
</plist>
```

### Блок 3. Задание 24. Сетевая безопасность: разрешение HTTP (cleartext) для локального сервера

Файл `block_3/b24_cleartext_http/network_security_config.xml`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<network-security-config>
<domain-config cleartextTrafficPermitted="true">
<domain includeSubdomains="false">10.0.2.2</domain>
<domain includeSubdomains="false">localhost</domain>
</domain-config>
</network-security-config>
```

Файл `block_3/b24_cleartext_http/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<uses-permission android:name="android.permission.INTERNET"/>
<application
android:label="my_app"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher"
android:networkSecurityConfig="@xml/network_security_config">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

### Блок 3. Задание 25. Нативный сплэш-скрин: flutter_native_splash

Файл `block_3/b25_native_splash/pubspec.yaml`:

```yaml
name: splash_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  flutter_native_splash: ^2.4.0
flutter_native_splash:
  color: "#6750A4"
  image: assets/icons/splash_logo.png
  android_12:
    color: "#6750A4"
    image: assets/icons/splash_logo.png
flutter:
  uses-material-design: true
  assets:
    - assets/icons/
```

### Блок 3. Задание 26. Глубокие ссылки: схема myapp://

Файл `block_3/b26_deep_links/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<application
android:label="my_app"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
<intent-filter>
<action android:name="android.intent.action.VIEW"/>
<category android:name="android.intent.category.DEFAULT"/>
<category android:name="android.intent.category.BROWSABLE"/>
<data android:scheme="myapp" android:host="open"/>
</intent-filter>
</activity>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

Файл `block_3/b26_deep_links/Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
<key>CFBundleDevelopmentRegion</key>
<string>$(DEVELOPMENT_LANGUAGE)</string>
<key>CFBundleDisplayName</key>
<string>My App</string>
<key>CFBundleExecutable</key>
<string>$(EXECUTABLE_NAME)</string>
<key>CFBundleIdentifier</key>
<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
<key>CFBundleInfoDictionaryVersion</key>
<string>6.0</string>
<key>CFBundleName</key>
<string>my_app</string>
<key>CFBundlePackageType</key>
<string>APPL</string>
<key>CFBundleShortVersionString</key>
<string>$(FLUTTER_BUILD_NAME)</string>
<key>CFBundleSignature</key>
<string>????</string>
<key>CFBundleVersion</key>
<string>$(FLUTTER_BUILD_NUMBER)</string>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>
<key>UIMainStoryboardFile</key>
<string>Main</string>
<key>CFBundleURLTypes</key>
<array>
<dict>
<key>CFBundleTypeRole</key>
<string>Editor</string>
<key>CFBundleURLName</key>
<string>ru.university.myapp</string>
<key>CFBundleURLSchemes</key>
<array>
<string>myapp</string>
</array>
</dict>
</array>
<key>UISupportedInterfaceOrientations</key>
<array>
<string>UIInterfaceOrientationPortrait</string>
<string>UIInterfaceOrientationLandscapeLeft</string>
<string>UIInterfaceOrientationLandscapeRight</string>
</array>
<key>UIViewControllerBasedStatusBarAppearance</key>
<false/>
<key>CADisableMinimumFrameDurationOnPhone</key>
<true/>
<key>UIApplicationSupportsIndirectInputEvents</key>
<true/>
</dict>
</plist>
```

### Блок 3. Задание 27. Динамические цвета Android 12+ (Monet): тема Material3.DayNight

Файл `block_3/b27_material3_daynight/styles.xml`:

```xml
<?xml version="1.0" encoding="utf-8"?>
<resources>
<style name="LaunchTheme" parent="@android:style/Theme.Light.NoTitleBar">
<item name="android:windowBackground">@drawable/launch_background</item>
<item name="android:forceDarkAllowed">false</item>
<item name="android:windowFullscreen">false</item>
<item name="android:windowDrawsSystemBarBackgrounds">false</item>
<item name="android:windowLayoutInDisplayCutoutMode">shortEdges</item>
</style>
<style name="NormalTheme" parent="Theme.Material3.DayNight.NoActionBar">
<item name="android:windowBackground">?android:attr/colorBackground</item>
</style>
</resources>
```

Файл `block_3/b27_material3_daynight/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
dependencies {
implementation("com.google.android.material:material:1.12.0")
}
```

### Блок 3. Задание 28. Файл конфигурации CocoaPods: platform :ios, 13.0

Файл `block_3/b28_podfile_ios13/Podfile`:

```ruby
platform :ios, '13.0'
ENV['COCOAPODS_DISABLE_STATS'] = 'true'
project 'Runner', {
'Debug' => :debug,
'Profile' => :release,
'Release' => :release,
}
def flutter_root
generated_xcode_build_settings_path = File.expand_path(File.join('..', 'Flutter', 'Generated.xcconfig'), __FILE__)
unless File.exist?(generated_xcode_build_settings_path)
raise "#{generated_xcode_build_settings_path} must exist. If you're running pod install manually, make sure flutter pub get is executed first"
end
File.foreach(generated_xcode_build_settings_path) do |line|
matches = line.match(/FLUTTER_ROOT\=(.*)/)
return matches[1].strip if matches
end
raise "FLUTTER_ROOT not found in #{generated_xcode_build_settings_path}. Try deleting Generated.xcconfig, then run flutter pub get"
end
require File.expand_path(File.join('packages', 'flutter_tools', 'bin', 'podhelper'), flutter_root)
flutter_ios_podfile_setup
target 'Runner' do
use_frameworks!
use_modular_headers!
flutter_install_all_ios_pods File.dirname(File.realpath(__FILE__))
target 'RunnerTests' do
inherit! :search_paths
end
end
post_install do |installer|
installer.pods_project.targets.each do |target|
flutter_additional_ios_build_settings(target)
target.build_configurations.each do |config|
config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
end
end
end
```

### Блок 3. Задание 29. ProGuard: обфускация и сжатие кода при релизной сборке

Файл `block_3/b29_proguard_rules/proguard-rules.pro`:

```text
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-dontwarn io.flutter.embedding.**
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
```

Файл `block_3/b29_proguard_rules/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
buildTypes {
release {
isMinifyEnabled = true
isShrinkResources = true
proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
```

### Блок 3. Задание 30. Ключи подписи (Keystore): key.properties без попадания паролей в Git

Файл `block_3/b30_keystore_signing/key.properties.example`:

```text
storePassword=ПАРОЛЬ_ХРАНИЛИЩА
keyPassword=ПАРОЛЬ_КЛЮЧА
keyAlias=upload
storeFile=/абсолютный/путь/к/upload-keystore.jks
```

Файл `block_3/b30_keystore_signing/build.gradle.kts`:

```kotlin
import java.io.FileInputStream
import java.util.Properties
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
val keystoreProperties = Properties()
val keystoreFile = rootProject.file("key.properties")
if (keystoreFile.exists()) {
keystoreProperties.load(FileInputStream(keystoreFile))
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
signingConfigs {
create("release") {
keyAlias = keystoreProperties["keyAlias"] as String?
keyPassword = keystoreProperties["keyPassword"] as String?
storeFile = (keystoreProperties["storeFile"] as String?)?.let { file(it) }
storePassword = keystoreProperties["storePassword"] as String?
}
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("release")
}
}
}
flutter {
source = "../.."
}
```

Файл `block_3/b30_keystore_signing/.gitignore`:

```text
android/key.properties
*.jks
*.keystore
```


## Блок 4 (задания 31–40). Правила линтера и качество кода

### Блок 4. Задание 31. Набор правил Very Good Analysis

Файл `block_4/b31_very_good_analysis/pubspec.yaml`:

```yaml
name: vga_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  very_good_analysis: ^6.0.0
flutter:
  uses-material-design: true
```

Файл `block_4/b31_very_good_analysis/analysis_options.yaml`:

```yaml
include: package:very_good_analysis/analysis_options.yaml
```

### Блок 4. Задание 32. Запрет пустых блоков catch (empty_catches) и логирование исключений

Файл `block_4/b32_empty_catches/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    empty_catches: true
    avoid_print: true
```

Файл `block_4/b32_empty_catches/main.dart`:

```dart
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
void main() {
try {
int.parse('не число');
} catch (error, stackTrace) {
debugPrint('Ошибка разбора числа: $error\n$stackTrace');
}
runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(body: Center(child: Text('Исключения логируются')))));
}
```

### Блок 4. Задание 33. Контроль длины строк (lines_longer_than_80_chars)

Файл `block_4/b33_line_length/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    lines_longer_than_80_chars: true
```

Файл `block_4/b33_line_length/main.dart`:

```dart
import 'package:flutter/material.dart';
void main() {
runApp(
const MaterialApp(
debugShowCheckedModeBanner: false,
home: Scaffold(
body: Center(
child: Text('Строки не длиннее 80 символов'),
),
),
),
);
}
```

### Блок 4. Задание 34. Сортировка импортов (directives_ordering)

Файл `block_4/b34_directives_ordering/main.dart`:

```dart
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
String greeting() => 'Привет';
Future<void> main() async {
await Future<void>.delayed(Duration.zero);
final number = Random().nextInt(10);
runApp(MaterialApp(home: Scaffold(body: Center(child: Text('${greeting()} $number')))));
SystemChrome.setPreferredOrientations(DeviceOrientation.values);
}
```

Файл `block_4/b34_directives_ordering/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    directives_ordering: true
```

### Блок 4. Задание 35. Запрет использования BuildContext после асинхронных пауз

Файл `block_4/b35_use_build_context_synchronously/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    use_build_context_synchronously: true
```

Файл `block_4/b35_use_build_context_synchronously/main.dart`:

```dart
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: SafeAsyncScreen()));
class SafeAsyncScreen extends StatefulWidget {
const SafeAsyncScreen({super.key});
@override
State<SafeAsyncScreen> createState() => _SafeAsyncScreenState();
}
class _SafeAsyncScreenState extends State<SafeAsyncScreen> {
Future<void> _run() async {
await Future<void>.delayed(const Duration(seconds: 1));
if (!mounted) return;
ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Контекст использован после проверки mounted')));
}
@override
Widget build(BuildContext context) {
return Scaffold(body: Center(child: FilledButton(onPressed: _run, child: const Text('Асинхронное действие'))));
}
}
```

### Блок 4. Задание 36. Документирование публичного API (public_member_api_docs)

Файл `block_4/b36_public_member_api_docs/main.dart`:

```dart
import 'package:flutter/material.dart';
/// Калькулятор стоимости заказа.
class PriceCalculator {
/// Создаёт калькулятор со ставкой налога [taxRate] от 0 до 1.
const PriceCalculator({required this.taxRate});
/// Ставка налога в долях единицы.
final double taxRate;
/// Возвращает сумму [net] вместе с налогом.
double withTax(double net) => net * (1 + taxRate);
}
/// Точка входа приложения.
void main() {
const calculator = PriceCalculator(taxRate: 0.2);
runApp(MaterialApp(home: Scaffold(body: Center(child: Text('Итого: ${calculator.withTax(1000)}')))));
}
```

Файл `block_4/b36_public_member_api_docs/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    public_member_api_docs: true
```

> Примечание: Документационные комментарии /// здесь обязательны: именно их наличие проверяет правило public_member_api_docs.

### Блок 4. Задание 37. Контроль именования файлов (file_names)

Файл `block_4/b37_file_names/main.dart`:

```dart
import 'package:flutter/material.dart';
class ProductPage extends StatelessWidget {
const ProductPage({super.key});
@override
Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Файл назван в snake_case')));
}
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: ProductPage()));
```

Файл `block_4/b37_file_names/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    file_names: true
```

### Блок 4. Задание 38. Запрет мутации параметров: неизменяемость аргументов

Файл `block_4/b38_immutable_arguments/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    parameter_assignments: true
    prefer_final_parameters: true
    prefer_final_locals: true
```

Файл `block_4/b38_immutable_arguments/main.dart`:

```dart
import 'package:flutter/material.dart';
List<int> sortedCopy(final List<int> input) => [...input]..sort();
int clampPositive(final int value) {
final result = value < 0 ? 0 : value;
return result;
}
void main() {
final source = <int>[3, 1, 2];
final result = sortedCopy(source);
runApp(MaterialApp(home: Scaffold(body: Center(child: Text('Исходный: $source\nОтсортированный: $result\n${clampPositive(-5)}')))));
}
```

### Блок 4. Задание 39. Предотвращение утечек: dispose() у AnimationController

Файл `block_4/b39_dispose_controllers/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    cancel_subscriptions: true
    close_sinks: true
```

Файл `block_4/b39_dispose_controllers/main.dart`:

```dart
import 'dart:async';
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: DisposeScreen()));
class DisposeScreen extends StatefulWidget {
const DisposeScreen({super.key});
@override
State<DisposeScreen> createState() => _DisposeScreenState();
}
class _DisposeScreenState extends State<DisposeScreen> with SingleTickerProviderStateMixin {
late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
final StreamController<int> _stream = StreamController<int>();
StreamSubscription<int>? _subscription;
int _last = 0;
@override
void initState() {
super.initState();
_subscription = _stream.stream.listen((value) => setState(() => _last = value));
_stream.add(1);
}
@override
void dispose() {
_subscription?.cancel();
_stream.close();
_controller.dispose();
super.dispose();
}
@override
Widget build(BuildContext context) {
return Scaffold(body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [RotationTransition(turns: _controller, child: const Icon(Icons.refresh, size: 64)), Text('Последнее значение потока: $_last')])));
}
}
```

> Примечание: В стандартном линтере Dart нет правила, проверяющего вызов dispose() у AnimationController. Правила cancel_subscriptions и close_sinks контролируют подписки и StreamController, а для контроллеров анимации используется ручной шаблон из этого файла (создание в поле, dispose() в State.dispose).

### Блок 4. Задание 40. Подавление предупреждения линтера на строке: // ignore

Файл `block_4/b40_ignore_rule/analysis_options.yaml`:

```yaml
include: package:flutter_lints/flutter.yaml
linter:
  rules:
    avoid_print: true
```

Файл `block_4/b40_ignore_rule/main.dart`:

```dart
import 'package:flutter/material.dart';
void main() {
// ignore: avoid_print
print('Разовая отладочная печать при запуске');
runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Scaffold(body: Center(child: Text('Правило отключено для одной строки')))));
}
```

> Примечание: Это единственная программа, где комментарий обязателен: директива // ignore: является комментарием. Риски: скрывает реальную ошибку, остаётся в коде навсегда и копируется, поэтому её применяют только для осознанных исключений и сгенерированного кода; вместо неё лучше исправить причину.


## Блок 5 (задания 41–50). Сборка, CI и аудит проекта

### Блок 5. Задание 41. Flavors в Android Gradle: dev и prod с суффиксом .dev

Файл `block_5/b41_android_flavors/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
flavorDimensions += "default"
productFlavors {
create("dev") {
dimension = "default"
applicationIdSuffix = ".dev"
versionNameSuffix = "-dev"
resValue("string", "app_name", "Store DEV")
}
create("prod") {
dimension = "default"
resValue("string", "app_name", "Store")
}
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
```

Файл `block_5/b41_android_flavors/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<application
android:label="@string/app_name"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

### Блок 5. Задание 42. Схемы сборки Xcode: RunnerDev и RunnerProd

Файл `block_5/b42_ios_schemes/Dev.xcconfig`:

```text
PRODUCT_BUNDLE_IDENTIFIER=ru.university.myapp.dev
PRODUCT_NAME=Store DEV
```

Файл `block_5/b42_ios_schemes/Prod.xcconfig`:

```text
PRODUCT_BUNDLE_IDENTIFIER=ru.university.myapp
PRODUCT_NAME=Store
```

Файл `block_5/b42_ios_schemes/create_schemes.rb`:

```ruby
require 'xcodeproj'
project = Xcodeproj::Project.open('Runner.xcodeproj')
target = project.targets.find { |item| item.name == 'Runner' }
%w[Dev Prod].each do |flavor|
%w[Debug Release Profile].each do |kind|
base = project.build_configurations.find { |config| config.name == kind }
next if base.nil?
name = "#{kind}-#{flavor}"
next if project.build_configurations.any? { |config| config.name == name }
project.add_build_configuration(name, kind == 'Debug' ? :debug : :release)
target.add_build_configuration(name, kind == 'Debug' ? :debug : :release)
target.build_configurations.find { |config| config.name == name }.build_settings.merge!(base.build_settings)
end
scheme = Xcodeproj::XCScheme.new
scheme.add_build_target(target)
scheme.set_launch_target(target)
scheme.launch_action.build_configuration = "Debug-#{flavor}"
scheme.test_action.build_configuration = "Debug-#{flavor}"
scheme.profile_action.build_configuration = "Profile-#{flavor}"
scheme.analyze_action.build_configuration = "Debug-#{flavor}"
scheme.archive_action.build_configuration = "Release-#{flavor}"
scheme.save_as(project.path, "Runner#{flavor}", true)
puts "Создана схема Runner#{flavor}"
end
project.save
```

### Блок 5. Задание 43. Раздельные иконки Dev и Prod: лента «DEV»

Файл `block_5/b43_dev_icons/flutter_launcher_icons-dev.yaml`:

```yaml
flutter_launcher_icons:
  android: "launcher_icon_dev"
  ios: true
  image_path: "assets/icons/app_icon_dev.png"
  remove_alpha_ios: true
```

Файл `block_5/b43_dev_icons/flutter_launcher_icons-prod.yaml`:

```yaml
flutter_launcher_icons:
  android: "launcher_icon"
  ios: true
  image_path: "assets/icons/app_icon.png"
  remove_alpha_ios: true
```

Файл `block_5/b43_dev_icons/add_dev_ribbon.dart`:

```dart
import 'dart:io';
import 'package:image/image.dart' as img;
void main(List<String> args) {
final source = args.isNotEmpty ? args[0] : 'assets/icons/app_icon.png';
final target = args.length > 1 ? args[1] : 'assets/icons/app_icon_dev.png';
final decoded = img.decodePng(File(source).readAsBytesSync());
if (decoded == null) {
stderr.writeln('Не удалось прочитать $source');
exit(1);
}
final height = decoded.height ~/ 5;
final top = decoded.height - height;
img.fillRect(decoded, x1: 0, y1: top, x2: decoded.width, y2: decoded.height, color: img.ColorRgb8(220, 20, 60));
img.drawString(decoded, 'DEV', font: img.arial48, x: decoded.width ~/ 2 - 60, y: top + (height - 48) ~/ 2, color: img.ColorRgb8(255, 255, 255));
File(target).writeAsBytesSync(img.encodePng(decoded));
print('Создано: $target');
}
```

### Блок 5. Задание 44. Git pre-commit hook: flutter analyze и flutter test

Файл `block_5/b44_pre_commit_hook/pre-commit`:

```bash
#!/usr/bin/env bash
set -e
echo "Запуск flutter analyze"
flutter analyze
echo "Запуск flutter test"
flutter test
echo "Проверки пройдены"
```

### Блок 5. Задание 45. Сборка релизных артефактов: APK и App Bundle

Файл `block_5/b45_release_build/build_release.sh`:

```bash
#!/usr/bin/env bash
set -e
flutter clean
flutter pub get
flutter build apk --split-per-abi
flutter build appbundle
ls -lh build/app/outputs/flutter-apk/*.apk
ls -lh build/app/outputs/bundle/release/*.aab
```

### Блок 5. Задание 46. GitHub Actions: автотестирование Pull Request в ветку main

Файл `block_5/b46_github_actions/ci.yml`:

```yaml
name: ci
on:
  pull_request:
    branches: [main]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: stable
          cache: true
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test --coverage
```

### Блок 5. Задание 47. Общий код в локальном пакете packages/ui_components

Файл `block_5/b47_local_package/pubspec.yaml`:

```yaml
name: shop_app
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  ui_components:
    path: packages/ui_components
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `block_5/b47_local_package/packages/ui_components/pubspec.yaml`:

```yaml
name: ui_components
description: "Учебный проект"
publish_to: "none"
version: 0.0.1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `block_5/b47_local_package/packages/ui_components/lib/ui_components.dart`:

```dart
library ui_components;
export 'src/primary_button.dart';
```

Файл `block_5/b47_local_package/packages/ui_components/lib/src/primary_button.dart`:

```dart
import 'package:flutter/material.dart';
class PrimaryButton extends StatelessWidget {
const PrimaryButton({super.key, required this.label, required this.onPressed});
final String label;
final VoidCallback onPressed;
@override
Widget build(BuildContext context) => FilledButton(onPressed: onPressed, child: Text(label));
}
```

### Блок 5. Задание 48. Переменные окружения через .env и flutter_dotenv

Файл `block_5/b48_dotenv/pubspec.yaml`:

```yaml
name: dotenv_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  flutter_dotenv: ^5.1.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  assets:
    - .env
```

Файл `block_5/b48_dotenv/.env`:

```text
API_KEY=abc123
BASE_URL=https://api.store.ru
```

Файл `block_5/b48_dotenv/.env.example`:

```text
API_KEY=
BASE_URL=
```

Файл `block_5/b48_dotenv/.gitignore`:

```text
.env
```

Файл `block_5/b48_dotenv/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
Future<void> main() async {
await dotenv.load(fileName: '.env');
runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: EnvScreen()));
}
class EnvScreen extends StatelessWidget {
const EnvScreen({super.key});
@override
Widget build(BuildContext context) {
final key = dotenv.env['API_KEY'] ?? 'не задан';
final url = dotenv.env['BASE_URL'] ?? 'не задан';
return Scaffold(appBar: AppBar(title: const Text('.env')), body: Center(child: Text('API_KEY: $key\nBASE_URL: $url', textAlign: TextAlign.center)));
}
}
```

> Примечание: Файл .env попадает в пакет приложения и может быть извлечён из APK, поэтому по-настоящему секретные ключи в клиенте хранить нельзя. Альтернатива без файла в ассетах: flutter run --dart-define-from-file=env.json.

### Блок 5. Задание 49. Генерация карты зависимостей проекта (граф модулей)

Файл `block_5/b49_dependency_graph/deps_graph.dart`:

```dart
import 'dart:convert';
import 'dart:io';
Future<void> main() async {
final result = await Process.run('flutter', ['pub', 'deps', '--json'], runInShell: true);
if (result.exitCode != 0) {
stderr.write(result.stderr);
exit(result.exitCode);
}
final data = jsonDecode(result.stdout as String) as Map<String, dynamic>;
final buffer = StringBuffer('digraph deps {\nrankdir=LR;\nnode [shape=box];\n');
for (final package in (data['packages'] as List<dynamic>).cast<Map<String, dynamic>>()) {
for (final dependency in (package['dependencies'] as List<dynamic>).cast<String>()) {
buffer.writeln('"${package['name']}" -> "$dependency";');
}
}
buffer.writeln('}');
File('deps.dot').writeAsStringSync(buffer.toString());
print('Записан deps.dot');
}
```

Файл `block_5/b49_dependency_graph/import_graph.dart`:

```dart
import 'dart:io';
void main() {
final feature = RegExp(r'lib/features/([a-z_]+)/');
final import = RegExp(r'import\s+.package:[a-z_0-9]+/features/([a-z_]+)/');
final relative = RegExp(r'import\s+.(?:\.\./)+([a-z_]+)/');
final edges = <String>{};
final files = Directory('lib').listSync(recursive: true).whereType<File>().where((file) => file.path.endsWith('.dart'));
for (final file in files) {
final from = feature.firstMatch(file.path.replaceAll('\\', '/'))?.group(1) ?? 'core';
for (final line in file.readAsLinesSync()) {
final target = import.firstMatch(line)?.group(1) ?? relative.firstMatch(line)?.group(1);
if (target != null && target != from) edges.add('"$from" -> "$target";');
}
}
File('modules.dot').writeAsStringSync('digraph modules {\nrankdir=LR;\n${edges.join('\n')}\n}\n');
print('Связей между модулями: ${edges.length}, записан modules.dot');
}
```

### Блок 5. Задание 50. Итоговый аудит структуры крупного проекта

Файл `block_5/b50_project_audit/audit.dart`:

```dart
import 'dart:io';
bool failed = false;
void check(String title, bool ok, [String details = '']) {
print('${ok ? '[OK]  ' : '[FAIL]'} $title${details.isEmpty ? '' : ': $details'}');
if (!ok) failed = true;
}
Future<void> main() async {
final main = File('lib/main.dart');
final codeLines = main.existsSync() ? main.readAsLinesSync().where((line) => line.trim().isNotEmpty && !line.trim().startsWith('//')).length : 9999;
check('main.dart содержит только запуск и инициализацию (не больше 25 строк)', codeLines <= 25, '$codeLines строк');
check('Есть разделение на core и features', Directory('lib/core').existsSync() && Directory('lib/features').existsSync());
final hardcoded = <String>[];
final pattern = RegExp(r'.assets/');
final files = Directory('lib').listSync(recursive: true).whereType<File>().where((file) => file.path.endsWith('.dart') && !file.path.contains('/gen/') && !file.path.endsWith('.gen.dart'));
for (final file in files) {
if (pattern.hasMatch(file.readAsStringSync())) hardcoded.add(file.path);
}
check('Нет захардкоженных строковых путей к ассетам (используйте flutter_gen)', hardcoded.isEmpty, hardcoded.join(', '));
final analyze = await Process.run('flutter', ['analyze'], runInShell: true);
check('flutter analyze не выводит ошибок', analyze.exitCode == 0 && analyze.stdout.toString().contains('No issues found'));
exit(failed ? 1 : 0);
}
```
