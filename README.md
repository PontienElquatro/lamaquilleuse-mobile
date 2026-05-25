# 💄 LaMaquilleuse — Mobile

> Application Flutter pour la plateforme LaMaquilleuse.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

## Architecture

Pattern **Clean Architecture + BLoC**

```
lib/
├── core/
│   ├── constants/     # Constantes (API URL, clés)
│   ├── theme/         # AppTheme, AppColors, spacing
│   ├── routes/        # GoRouter — navigation
│   └── network/       # DioClient avec interceptors JWT
│
├── features/
│   ├── auth/          # Authentification (BLoC)
│   ├── home/          # Exploration marketplace
│   ├── services/      # Détail prestations
│   ├── profile/       # Profil artiste
│   ├── booking/       # Réservation
│   ├── dashboard/     # Dashboard maquilleuse
│   └── messages/      # Chat temps réel
│
└── shared/
    └── widgets/       # Composants réutilisables
```

## Installation

```bash
flutter pub get
flutter run
```

## Configuration

Modifier `lib/core/constants/app_constants.dart` :
- `baseUrl` → URL de l'API de production
- `devBaseUrl` → URL locale (Android: 10.0.2.2, iOS: localhost)

## Licence

Propriétaire — © 2025 LaMaquilleuse
