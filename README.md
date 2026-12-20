# yellowfit – Pamuk Fitness

Persönliche Fitness-App **Pamuk Fitness**, bestehend aus einer Flutter-App und einem Node.js-Backend.

## Projektziel

- **Trainingslog**: Übungen, Sätze, Wiederholungen und Gewichte erfassen und nachschlagen.
- **Lokale SQLite-Datenbank** in der App – funktioniert offline, synchronisiert bei Verbindung.
- **Node.js-Backend** auf eigenem Server mit **WebSocket-Live-Updates** zwischen Geräten.
- **Später**: Import eines Trainingsplans aus JSON.

## Design

Gelb-Schwarz-Theme (Material 3, dunkle Basis), inspiriert von [fitnessstudio-linz.at](https://fitnessstudio-linz.at/):

| Rolle        | Farbe     |
|--------------|-----------|
| Primär       | `#FFD100` |
| Hintergrund  | `#0D0D0D` |
| Sekundär     | `#1A1A1A` |
| Akzent       | `#FFFFFF` |

## Struktur

```
yellowfit/
├── app/        Flutter-App (Android, iOS, Web, Windows) – siehe app/README.md
└── backend/    Node.js-Backend (REST + WebSocket), läuft später auf eigenem Server
```

## Status

- [x] Flutter-Scaffold mit Theme und drei Tabs (Training, Statistik, Profil)
- [ ] Trainingslog mit SQLite
- [ ] Node.js-Backend mit WebSocket
- [ ] JSON-Import für Trainingspläne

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
