import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/views/bookings_view.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/settings_view.dart';

bool isSupportedPlatform() {
  if (kIsWeb) {
    return false;
  }
  if (defaultTargetPlatform == TargetPlatform.android) {
    return true;
  }
  return false;
}

void main() {
  if (isSupportedPlatform()) {
    runApp(const SouthseaCinemaApp());
  } else {
    runApp(const UnsupportedPlatformApp());
  }
}

class UnsupportedPlatformApp extends StatelessWidget {
  const UnsupportedPlatformApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              'This app saves orders with SQLite and is set up to run on '
              'Android only. Stop the app and run it on an Android emulator '
              'or device instead.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}

class SouthseaCinemaApp extends StatefulWidget {
  const SouthseaCinemaApp({super.key});

  @override
  State<SouthseaCinemaApp> createState() => _SouthseaCinemaAppState();
}

class _SouthseaCinemaAppState extends State<SouthseaCinemaApp> {
  @override
  void initState() {
    super.initState();
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final SharedPreferencesAsync prefs = SharedPreferencesAsync();
    final String? savedMode = await prefs.getString(prefThemeMode);
    themeModeNotifier.value =
        savedMode == 'light' ? ThemeMode.light : ThemeMode.dark;
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme lightColorScheme = ThemeData.light().colorScheme.copyWith(
          primary: cinemaBrandDark,
          secondary: cinemaBrand,
          surface: Colors.white,
        );
    final ColorScheme darkColorScheme = ThemeData.dark().colorScheme.copyWith(
          primary: cinemaBrand,
          secondary: cinemaBrandDark,
          surface: cinemaSurface,
        );

    final ThemeData lightTheme = ThemeData.light().copyWith(
      scaffoldBackgroundColor: const Color(0xFFF6F8FA),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: cinemaBrandDark,
        iconTheme: const IconThemeData(color: cinemaBrandDark),
        titleTextStyle:
            cinemaHeaderStyle.copyWith(color: lightColorScheme.onSurface),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      textTheme: ThemeData.light().textTheme.apply(
            bodyColor: lightColorScheme.onSurface,
            displayColor: lightColorScheme.onSurface,
          ),
      cardColor: Colors.white,
      colorScheme: lightColorScheme,
    );

    final ThemeData darkTheme = ThemeData.dark().copyWith(
      scaffoldBackgroundColor: cinemaBackground,
      appBarTheme: AppBarTheme(
        backgroundColor: cinemaBackground,
        iconTheme: const IconThemeData(color: cinemaBrand),
        titleTextStyle:
            cinemaHeaderStyle.copyWith(color: darkColorScheme.onSurface),
        elevation: 0,
      ),
      textTheme: ThemeData.dark().textTheme.apply(
            bodyColor: darkColorScheme.onSurface,
            displayColor: darkColorScheme.onSurface,
          ),
      colorScheme: darkColorScheme,
    );

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeModeNotifier,
      builder: (BuildContext context, ThemeMode themeMode, Widget? child) {
        return MaterialApp(
          title: appTitle,
          debugShowCheckedModeBanner: false,
          themeMode: themeMode,
          theme: lightTheme,
          darkTheme: darkTheme,
          initialRoute: '/',
          routes: {
            '/': (context) => const HomeView(),
            '/basket': (BuildContext context) => const BasketView(),
            '/settings': (BuildContext context) => const SettingsView(),
            '/orders': (BuildContext context) => const BookingsView(),
          },
        );
      },
    );
  }
}
