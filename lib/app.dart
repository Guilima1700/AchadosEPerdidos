import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:me_pdm/app_state.dart';
import 'package:me_pdm/screens/home_screen.dart';
import 'package:me_pdm/screens/item_details_screen.dart';
import 'package:me_pdm/screens/login_screen.dart';
import 'package:me_pdm/screens/lost_items_screen.dart';
import 'package:me_pdm/screens/profile_screen.dart';
import 'package:me_pdm/screens/register_category_screen.dart';
import 'package:me_pdm/screens/register_found_item_screen.dart';
import 'package:me_pdm/screens/register_lost_item_screen.dart';
import 'package:me_pdm/screens/register_user_screen.dart';
import 'package:me_pdm/screens/search_screen.dart';

class AchadosPerdidosApp extends StatefulWidget {
  const AchadosPerdidosApp({super.key});

  @override
  State<AchadosPerdidosApp> createState() => _AchadosPerdidosAppState();
}

class _AchadosPerdidosAppState extends State<AchadosPerdidosApp> {
  final AppState appState = AppState();

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF0F766E);

    return AppStateScope(
      appState: appState,
      notifier: appState.notifier,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Achados e Perdidos UNIT',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: seedColor,
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFF4F7FB),
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            centerTitle: false,
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: Color(0xFF0F172A),
          ),
          cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            labelStyle: const TextStyle(color: Color(0xFF64748B)),
            prefixIconColor: const Color(0xFF64748B),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFF0F766E), width: 1.5),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              minimumSize: const Size(double.infinity, 54),
              backgroundColor: const Color(0xFF0F766E),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          chipTheme: ChipThemeData(
            backgroundColor: Colors.white,
            selectedColor: const Color(0xFFCCFBF1),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
            labelStyle: const TextStyle(
              color: Color(0xFF0F172A),
              fontWeight: FontWeight.w600,
            ),
          ),
          navigationBarTheme: NavigationBarThemeData(
            indicatorColor: const Color(0xFFCCFBF1),
            backgroundColor: Colors.white,
            labelTextStyle: WidgetStateProperty.all(
              const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        home: const AuthGate(),
        routes: {
          '/home': (context) => const HomeScreen(),
          '/lost-items': (context) => const LostItemsScreen(),
          '/register-lost': (context) => const RegisterLostItemScreen(),
          '/register-found': (context) => const RegisterFoundItemScreen(),
          '/register-user': (context) => const RegisterScreen(),
          '/register-category': (context) => const RegisterCategoryScreen(),
          '/search': (context) => const SearchScreen(),
          '/details': (context) => const ItemDetailsScreen(),
          '/profile': (context) => const ProfileScreen(),
        },
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData) {
          return const HomeScreen();
        }

        return const LoginScreen();
      },
    );
  }
}