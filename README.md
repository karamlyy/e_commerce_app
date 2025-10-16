### E‑Commerce App (Flutter)

A clean-architecture Flutter e‑commerce sample featuring authentication, product listing and details, cart, and wishlist with persistent storage. It uses BLoC for state management, `go_router` for navigation, `dio` for networking, dependency injection via `get_it`/`injectable`, and `shared_preferences` for simple persistence.

---

### Features
- **Authentication**: Login against a fake store API and persist session token
- **Home & Navigation**: Bottom navigation shell to main sections
- **Products**: Paginated product list and product details screens
- **Cart**: Local cart management via BLoC
- **Wishlist**: Persistent wishlist stored with `shared_preferences`
- **Responsive UI**: `flutter_screenutil` and custom Urbanist font
- **SVG & Cached Images**: `flutter_svg` and `cached_network_image`

---

### Tech Stack
- **Framework**: Flutter (Dart SDK ^3.9.2), Material 3
- **Routing**: `go_router`
- **State Management**: `flutter_bloc`, `equatable`, `formz`
- **Networking**: `dio` with interceptors; `.env` via `flutter_dotenv`
- **Dependency Injection**: `get_it` (+ `injectable` and `injectable_generator` via `build_runner`)
- **Persistence**: `shared_preferences` for token, flags, wishlist items
- **Utilities/UI**: `cached_network_image`, `flutter_svg`, `flutter_screenutil`

Dev tools: `flutter_lints`, `build_runner`, `injectable_generator`, `flutter_launcher_icons`.

---

### Project Structure
```
lib/
  core/
    di/                 // service locator setup
    error/              // Failure types
    network/            // dio client, endpoints, routes abstraction
    services/           // auth + preferences services
  data/
    datasources/        // remote data sources (auth, products)
    endpoints/          // endpoint classes per feature
    repositories/       // repositories (auth, cart, product, wishlist)
  domain/
    entities/           // domain entities (e.g., LoginInput)
  models/               // DTOs / models (Product, AuthResult)
  presentation/
    bloc/               // feature BLoCs (auth, nav, products, cart, wishlist)
    routes/             // app router (go_router)
    screens/            // feature screens grouped by module
    theme/              // UI color/theme
    widgets/            // shared widgets
  main.dart             // app bootstrap (env, DI, router, BLoCs)
```

Key flows:
- `main.dart` loads `.env`, sets up DI (`setupServiceLocator()`), and picks initial route by `PreferencesService.getAuthorizationPassed()`.
- `AppRouter.create(authorized: ...)` computes initial location and route table.
- `createDioClient()` reads `BASE_URL` from `.env` (defaults to `https://fakestoreapi.com`) and registers interceptors and timeouts.
- Remote calls go through `data/datasources/*` using strongly-typed `Endpoint` classes.
- Repositories expose use-case-friendly methods consumed by BLoCs and services.
- `AuthService` persists token and authorization flag through `PreferencesService`.

---

### Environment Configuration
The app expects an `.env` file at the project root (registered in `pubspec.yaml`).

Sample `.env`:
```
BASE_URL=https://fakestoreapi.com
```

Notes:
- If `BASE_URL` is omitted, it defaults to `https://fakestoreapi.com`.
- Do not commit secrets. This sample uses a public fake API.

---

### Installation & Setup
1) Ensure Flutter is installed and on Dart SDK compatible with `^3.9.2`.
2) Fetch packages:
```
flutter pub get
```
3) Create `.env` with your desired `BASE_URL`.
4) (Optional) Generate code if you add new injectable annotations:
```
dart run build_runner build --delete-conflicting-outputs
```

Assets and fonts are pre-registered in `pubspec.yaml` under `assets/` and `fonts/`.

---

### Running the App
```
flutter run
```

Select your target (iOS Simulator, Android Emulator, Web, or Desktop) as supported by your Flutter installation.

---

### Building
- Android (APK):
```
flutter build apk --release
```

- iOS (requires macOS/Xcode):
```
flutter build ios --release
```

- Web:
```
flutter build web --release
```

---

### API Overview
- Base URL: from `.env` `BASE_URL` (default `https://fakestoreapi.com`)
- Endpoints (see `lib/core/network/api_routes.dart`):
  - `POST /auth/login` (see `LoginEndpoint`) returns `{ token }`
  - `GET /products` with optional query `limit`, `skip` (see `ProductsEndpoint`)
  - `GET /products/:id` (see `ProductByIdEndpoint`)

Networking details:
- `dio` timeouts set to 15s; responses validated for 2xx/3xx
- Transparent request/response logging via `LogInterceptor`

---

### State Management
- BLoCs per feature in `presentation/bloc/*` with `equatable` for states, `formz` for inputs
- Global provisioning via `MultiBlocProvider` in `main.dart`

---

### Persistence
- `PreferencesService` wraps `SharedPreferences` for:
  - `auth_token` (session token)
  - `auth_passed` (boolean to control initial route)
  - `user_id` (optional)
- `WishlistRepository` stores a JSON list of `Product` in `SharedPreferences`

---

### Navigation
- `go_router` with centralized routes in `presentation/routes/app_router.dart`:
  - `/welcome`, `/login`, `/home`, `/products`, `/product/:id`, `/cart`, `/wishlist`
  - Initial location set to `/home` if authorized, otherwise `/welcome`

---

### Theming & UI
- Material 3, custom `Urbanist` font, colors from `presentation/theme/uicolor.dart`
- Scales across devices with `flutter_screenutil`
- SVGs and raster images in `assets/icons` and `assets/images`

---

### Development Notes
- Error handling: network failures mapped to `AppFailure` in repositories/services
- DI: `get_it` service locator initialized in `core/di/service_locator.dart`
- Logging: request/response via `dio` `LogInterceptor`

---


