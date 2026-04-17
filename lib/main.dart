import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'signup_page.dart';
import 'signin_page.dart';
import 'welcome_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool? _loggedIn;

  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _loggedIn = prefs.getBool('loggedIn') ?? false;
    });
  }

  void _onSignedIn() {
    setState(() {
      _loggedIn = true;
    });
  }

  void _onSignedOut() {
    setState(() {
      _loggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: _loggedIn == null
            ? const Scaffold(body: Center(child: CircularProgressIndicator()))
            : _loggedIn!
            ? WelcomePage(onSignOut: _onSignedOut)
            : AuthSwitcher(onAuthSuccess: _onSignedIn),
      ),
    );
  }
}

class AuthSwitcher extends StatefulWidget {
  final VoidCallback onAuthSuccess;
  const AuthSwitcher({super.key, required this.onAuthSuccess});

  @override
  State<AuthSwitcher> createState() => _AuthSwitcherState();
}

class _AuthSwitcherState extends State<AuthSwitcher> {
  bool showSignIn = true;

  void toggle() => setState(() => showSignIn = !showSignIn);

  @override
  Widget build(BuildContext context) {
    return showSignIn
        ? SignInPage(
            onAuthSuccess: widget.onAuthSuccess,
            onSwitchToSignUp: toggle,
          )
        : SignUpPage(
            onAuthSuccess: widget.onAuthSuccess,
            onSwitchToSignIn: toggle,
          );
  }
}
