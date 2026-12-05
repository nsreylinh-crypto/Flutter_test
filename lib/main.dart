import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// Updated import to reflect the 'bloc' subfolder:
import 'package:fluttertest/home/bloc/home_bloc.dart';
import 'package:fluttertest/screens/counter_bloc_screen.dart';
//import 'package:shared_preferences/shared_preferences.dart';
//import 'screens/login_screen.dart';
//import 'screens/main_layout.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

/*
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  
  final isDarkMode = prefs.getBool('is_dark_mode') ?? false;
  final isLoggedIn = prefs.getBool('is_logged_in') ?? false;

  runApp(MyApp(
    initialIsDark: isDarkMode,
    isLoggedIn: isLoggedIn,
  ));
}

class MyApp extends StatefulWidget {
  final bool initialIsDark;
  final bool isLoggedIn;

  const MyApp({
    super.key,
    required this.initialIsDark,
    required this.isLoggedIn,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _themeMode = widget.initialIsDark ? ThemeMode.dark : ThemeMode.light;
  }

  void toggleTheme(bool isDark) async {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark_mode', isDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AURA BG Store',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF3F51B5),
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFBFBFD),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF3F51B5),
        brightness: Brightness.dark,
      ),
      initialRoute: widget.isLoggedIn ? '/app' : '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/app': (context) => MainNavigationLayout(
              onToggleTheme: toggleTheme,
              isDark: _themeMode == ThemeMode.dark,
            ),
      },
    );
  }*/


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const CounterBlocScreen(),
      ),
    );
  }
}


