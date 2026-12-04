# Southsea Cinema

A mobile Flutter app for viewing films and booking tickets at Southsea Cinema & Arts Centre. The app currently supports Android only.

## Features

- View a list of films loaded from the app's movie data.
- Select ticket quantities and add them to a basket.
- Remove items and see the subtotal, booking fee and total.
- Complete checkout and save orders to a SQLite database.
- View saved orders on the bookings screen.
- Save customer name, address, email and newsletter preference.
- Switch between light and dark mode across the whole app.

Customer details, newsletter preference and the selected theme are stored on the device using `SharedPreferencesAsync`.

## Install dependencies

Make sure Flutter is installed and configured.

```sh
flutter pub get
```

## Run on an Android emulator

1. Start an Android emulator.
2. Check that the emulator is available:

```sh
flutter devices
```

1. Run the app using the emulator's device ID:

```sh
flutter run -d <emulator-id>
```

The app only supports Android.

## Run tests

```sh
flutter test
```

## Project structure

```text
southsea_cinema/
├── lib/
│   ├── database/       # SQLite database setup
│   ├── models/         # Movies, basket items, orders and settings
│   ├── repositories/   # Movie and basket data handling
│   ├── views/          # App screens
│   └── widgets/        # Shared UI components
├── assets/             # Movie data and images
├── test/               # Widget, model, repository and database tests
├── pubspec.yaml        # Project dependencies and assets
└── README.md
```

## Booking screenshot

![Booking screenshot](images/Booking%20Screenshot.png)

## Basket screenshot

![Basket screenshot](images/Basket%20Screenshot.png)
