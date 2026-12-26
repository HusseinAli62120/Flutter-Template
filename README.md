# Flutter Starter Template

A modular, production-ready Flutter starter template built around **Riverpod 3**, **GoRouter**, **Dio**, **Hive CE**, **shadcn/ui-inspired theming**, and **gen-l10n** localization.

## Tech Stack

- **State Management:** `flutter_riverpod` (v3 `NotifierProvider` architecture)
- **Routing:** `go_router` (reactive auth guards & session refresh)
- **Networking:** `dio` (dual public/private instances + queued 401 token refresh)
- **Connectivity:** `connectivity_plus` (3-state network monitor + global overlay)
- **Storage:** `hive_ce` / `hive_ce_flutter` (preferences) & `flutter_secure_storage` (tokens)
- **Theming:** Custom `AppColors` `ThemeExtension` (shadcn/ui Neutral palette)
- **Localization:** `flutter_localizations` & `gen-l10n` (EN + AR with RTL support)
- **Feedback & Branding:** `toastification`, `flutter_native_splash`

---

## Getting Started

### 1. Clone & Rename the Package

After cloning or creating a repository from this template, rename the package to match your app:

1. Replace **every instance** of `flutter_template` with your new package name (e.g., `my_app`) across the project:
   - `name:` in `pubspec.yaml`
   - All `package:flutter_template/...` imports in `lib/` and `test/`
2. Update your platform identifiers for store releases:
   - **Android:** `applicationId` and `namespace` in `android/app/build.gradle(.kts)` and `android:label` in `android/app/src/main/AndroidManifest.xml`
   - **iOS:** `PRODUCT_BUNDLE_IDENTIFIER` and `CFBundleDisplayName` in `ios/Runner/Info.plist` / Xcode project settings
3. Regenerate the splash screen after updating your branding assets:
   ```bash
   dart run flutter_native_splash:create
   ```

### 2. Configure Environment Variables

Create your development and production environment files from `.env.example` (both are gitignored):

```bash
cp .env.example .env.development
cp .env.example .env.production
```

```env
# .env.development (gitignored — never commit)
API_BASE_URL=[https://dev-api.your-backend.com](https://dev-api.your-backend.com)
```

```env
# .env.production (gitignored — never commit)
API_BASE_URL=[https://api.your-backend.com](https://api.your-backend.com)
```

### 3. Install Dependencies & Generate Localizations

```bash
flutter pub get
flutter gen-l10n
```

### 4. Run & Build

Always pass `--dart-define-from-file` so compile-time environment variables are injected:

```bash
# Run locally (development)
flutter run --dart-define-from-file=.env.development

# Build Android APK (production, obfuscated, arm64-only for smaller APK size)
flutter build apk --release --obfuscate --split-debug-info=build/app/outputs/symbols/v1.0.0+1 --target-platform android-arm64 --dart-define-from-file=.env.production

# Build Android App Bundle (Play Store)
flutter build appbundle --release --obfuscate --split-debug-info=build/app/outputs/symbols/v1.0.0+1 --dart-define-from-file=.env.production

# Build iOS (production)
flutter build ios --release --obfuscate --split-debug-info=build/app/outputs/symbols/v1.0.0+1 --dart-define-from-file=.env.production
```

*(Notes: Update `v1.0.0+1` in `--split-debug-info` to match your `pubspec.yaml` version on each release and archive the generated `symbols/` folder for crash de-obfuscation. In VS Code, add `"toolArgs": ["--dart-define-from-file=.env.development"]` to `.vscode/launch.json` to avoid typing the flag locally. Editing `.env.*` files requires a full restart rather than hot reload.)*

---

## Useful Scripts

> **Before pushing:** Run formatting, static analysis, and the full test suite to match CI:
> ```bash
> dart format --output=none --set-exit-if-changed . && flutter analyze && flutter test
> ```

```bash
# Regenerate localization files after editing .arb files
flutter gen-l10n

# Regenerate native splash screens after updating splash assets/config
dart run flutter_native_splash:create

# Static analysis & code formatting
flutter analyze
dart format .

# Run unit & widget tests
flutter test

# Clean build artifacts and reinstall dependencies
flutter clean && flutter pub get && flutter gen-l10n

# Check for outdated packages
flutter pub outdated

```

---

## Project Structure

```text
lib/
├── core/
│   ├── auth/          # AuthNotifier & authProvider
│   ├── locale/        # LocaleNotifier, localeProvider & context.l10n
│   ├── network/       # ApiConfig, Dio providers, connectivity & NetworkWatchdog
│   ├── router/        # AppRoutes, routerProvider, RouterRefreshNotifier & requireAuth
│   ├── storage/       # LocalStorageService, SecureStorageService & StorageKeys
│   └── theme/         # AppColors ThemeExtension, light/dark themes & ThemeModeNotifier
├── l10n/              # .arb translation files & generated AppLocalizations
├── models/            # Shared data models (e.g., Auth)
├── pages/             # Feature screens (home, login, etc.)
├── utils/             # Reusable helpers (e.g., showToast)
└── main.dart          # App bootstrap, ProviderScope & MaterialApp.router
```

---

## Core Modules

### 1. Storage Layer (`lib/core/storage/`)

**Purpose:** Separates non-sensitive app preferences (theme mode, locale) stored in **Hive CE** (`LocalStorageService`) from sensitive credentials (refresh/access tokens) stored in encrypted platform keychains (`SecureStorageService`). All keys are centralized in `StorageKeys` to prevent typos.

**Example Usage:**

```dart
// Read / write non-sensitive preferences
final localStorage = ref.read(localStorageProvider);
await localStorage.put(StorageKeys.themeMode, 'dark');
final savedTheme = localStorage.get<String>(StorageKeys.themeMode);

// Read / write sensitive tokens
final secureStorage = ref.read(secureStorageProvider);
await secureStorage.write(StorageKeys.refreshToken, token);
final refreshToken = await secureStorage.read(StorageKeys.refreshToken);
```

---

### 2. Authentication State (`lib/core/auth/`)

**Purpose:** Holds the current authenticated user (`Auth?`) in `authProvider` (`AuthNotifier`). Coordinates token persistence with auth state changes—writing tokens before updating state on `login()` and clearing tokens before resetting state to `null` on `logout()` so route redirects and initial API calls never race.

**Example Usage:**

```dart
// Log in (persists tokens and triggers GoRouter redirect)
await ref.read(authProvider.notifier).login(
  id: user.id,
  userName: user.userName,
  role: user.role,
  accessToken: accessToken,
  refreshToken: refreshToken,
);

// Watch current user in a ConsumerWidget
final auth = ref.watch(authProvider);
Text('Welcome, ${auth?.userName ?? 'Guest'}');

// Log out (clears tokens and redirects to /login)
await ref.read(authProvider.notifier).logout();
```

---

### 3. Routing (`lib/core/router/`)

**Purpose:** Centralizes all route paths in `AppRoutes` and connects `GoRouter` to Riverpod via `RouterRefreshNotifier` so redirects run automatically whenever `authProvider` changes. The extracted `requireAuth` guard:
- Attempts a one-time `/refresh` session restore if a stored refresh token exists.
- Redirects unauthenticated users away from protected routes to `/login`.
- Redirects authenticated users away from `AppRoutes.authRoutes` back to their intended `?from=` destination or `AppRoutes.index`.

**Example Usage:**

```dart
// Navigate using centralized route constants
context.go(AppRoutes.index);
context.push(AppRoutes.login);

// Add a new public auth route in app_routes.dart
abstract final class AppRoutes {
  static const String index = '/';
  static const String login = '/login';
  static const String register = '/register';

  static const Set<String> authRoutes = {
    login,
    register,
  };
}
```

---

### 4. Connectivity (`lib/core/network/`)

**Purpose:** Tracks real internet availability—not just active Wi-Fi/cellular interfaces—using `connectivity_plus` combined with a DNS lookup, exposing a 3-state `NetworkStatus` (`online`, `offline`, `notConnected`). `NetworkWatchdog` wraps the app inside `MaterialApp.router`'s `builder` to display a full-screen overlay when disconnected without mutating the `GoRouter` navigation stack.

**Example Usage:**

```dart
// Read live connectivity status in any ConsumerWidget
final status = ref.watch(networkStatusProvider).value;

if (status == NetworkStatus.online) {
  // Safe to trigger network-dependent UI actions
}
```

*(Note: Android release builds require `ACCESS_NETWORK_STATE` and `INTERNET` permissions in `android/app/src/main/AndroidManifest.xml`, which are already included.)*

---

### 5. Networking & Error Feedback (`lib/core/network/` & `lib/utils/`)

**Purpose:** Provides two dedicated `Dio` instances:
- **`publicDioProvider`:** Unauthenticated client for `/auth/login`, `/auth/register`, and `/auth/refresh`.
- **`privateDioProvider`:** Authenticated client with a `QueuedInterceptor` (`_AuthInterceptor`) that attaches `Authorization: Bearer <accessToken>` to every request, refreshes expired tokens once on `401` using `publicDioProvider`, retries the original request, and logs the user out if refresh fails.

Request-specific errors are handled at the call site and surfaced via the reusable `showToast` helper (`toastification`).

**Example Usage:**

```dart
// Unauthenticated request (e.g., Login)
try {
  final response = await ref.read(publicDioProvider).post>(
    ApiEndpoints.login,
    data: {'email': email, 'password': password},
  );
  // Pass response data to authProvider.notifier.login(...)
} on DioException catch (_) {
  showToast(context, message: 'Invalid email or password.');
}

// Authenticated request (Bearer token & 401 refresh handled automatically)
final profile = await ref
    .read(privateDioProvider)
    .get>('/profile');
```

---

### 6. Theming (`lib/core/theme/`)

**Purpose:** Implements a custom `AppColors` `ThemeExtension` mapped to the default **shadcn/ui Neutral** light and dark palettes, paired with dedicated `lightTheme` and `darkTheme` definitions. `themeModeProvider` persists the user's preference (`light`, `dark`, or `system`) in Hive.

**Example Usage:**

```dart
// Access theme-aware design tokens in any widget
final colors = AppColors.of(context);

Container(
  decoration: BoxDecoration(
    color: colors.card,
    border: Border.all(color: colors.border),
    borderRadius: BorderRadius.circular(12),
  ),
  child: Text(
    'Card Title',
    style: TextStyle(color: colors.cardForeground),
  ),
);

// Switch and persist theme mode
ref.read(themeModeProvider.notifier).setTheme(ThemeMode.dark);
ref.read(themeModeProvider.notifier).setTheme(ThemeMode.system);
```

---

### 7. Localization (`lib/l10n/` & `lib/core/locale/`)

**Purpose:** Uses Flutter's built-in `gen-l10n` pipeline for type-safe translations and automatic RTL layout support (`app_en.arb` and `app_ar.arb`). `localeProvider` persists the chosen language in Hive, with `null` representing the device's system locale.

**Example Usage:**

```dart
// Display translated strings using the context.l10n extension
Text(context.l10n.welcomeUser(auth?.userName ?? 'Guest'));
Text(context.l10n.login);

// Switch language at runtime
ref.read(localeProvider.notifier).setLocale(const Locale('ar')); // Arabic (auto-RTL)
ref.read(localeProvider.notifier).setLocale(const Locale('en')); // English
ref.read(localeProvider.notifier).setLocale(null);               // Follow system locale
```

After adding new keys to `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`, regenerate the Dart files:

```bash
flutter gen-l10n
```

---

### 8. Environment Configuration (`lib/core/network/api_config.dart`)

**Purpose:** Keeps environment-specific values like `API_BASE_URL` out of version control via `.gitignore` (`.env.development` and `.env.production`) while providing `.env.example` as documentation for collaborators. `ApiConfig.validate()` runs at startup in `main.dart` so missing variables fail fast during development.

**Example Usage:**

```dart
// In main.dart
void main() {
  ApiConfig.validate();
  // ...
}

// Accessing the configured base URL
final url = ApiConfig.baseUrl;
```

> **Security Note:** `--dart-define-from-file` keeps URLs and configuration out of Git, not out of the compiled app binary. Never store private backend secrets (such as database credentials or admin API keys) in client-side `.env.*` files.