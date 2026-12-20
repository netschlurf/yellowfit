# Pamuk Fitness – Flutter-App

Persönliche Fitness-App mit Trainingslog. Geplant: lokale SQLite-Datenbank,
Anbindung an ein Node.js-Backend mit WebSocket-Live-Updates und später der
Import eines JSON-Trainingsplans.

Aktueller Stand: visuelles Gerüst mit Theme und Tab-Navigation, keine Daten
und keine Logik.

## Struktur

```
lib/
├── main.dart                   Einstieg, MaterialApp mit Theme
├── theme/
│   └── app_theme.dart          Farben (AppColors) und Material-3-Theme (AppTheme)
├── screens/                    ein StatelessWidget pro Tab
│   ├── training_screen.dart
│   ├── stats_screen.dart
│   └── profile_screen.dart
└── widgets/                    wiederverwendbare Komponenten
    ├── app_shell.dart          Scaffold mit AppBar und NavigationBar
    └── placeholder_screen.dart Platzhalter-Inhalt für Screens
```

## Design

Gelb-Schwarz-Theme, Material 3 mit dunkler Basis:

- Primär `#FFD100` (Gelb)
- Hintergrund `#0D0D0D` (Schwarz)
- Sekundär `#1A1A1A` (Dunkelgrau)
- Akzent `#FFFFFF` (Weiß)

## Entwicklung

```sh
flutter pub get
flutter run
flutter test
```
