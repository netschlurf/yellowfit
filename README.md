# yellowfit

Fitness-App bestehend aus einer Flutter-App und einem Node.js-Backend.

## Struktur

```
yellowfit/
├── app/        Flutter-App (Android, iOS, Web, Desktop)
└── backend/    Node.js-Backend (REST-API), läuft später auf eigenem Server
```

## Voraussetzungen

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable)
- [Node.js](https://nodejs.org/) >= 20

## Entwicklung

### App

```sh
cd app
flutter pub get
flutter run
```

### Backend

```sh
cd backend
npm install
npm run dev
```

## Lizenz

MIT – siehe [LICENSE](LICENSE).
