import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mft/services/auth_gate.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'pages/landing_page.dart';
import 'theme/app_theme.dart';
import 'providers/content_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MFTApp());
}

class MFTApp extends StatelessWidget {
  const MFTApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ContentProvider(),
      child: MaterialApp(
        title: 'MFT-ACCOUNTING',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        initialRoute: '/',
        routes: {
          '/': (_) => const LandingPage(),
          '/admin': (_) => const AuthGate(),
        },
      ),
    );
  }
}
