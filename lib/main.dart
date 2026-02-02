import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'logic/state_provider.dart';
import 'ui/home_screen.dart';
import 'ui/camera_scan.dart';
import 'ui/voice_bot.dart';
import 'ui/decision_card.dart';
import 'ui/login_screen.dart';
import 'ui/admin_dashboard.dart';
import 'ui/dealer_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const FasalParakhApp());
}

class FasalParakhApp extends StatelessWidget {
  const FasalParakhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
      ],
      child: MaterialApp(
        title: 'Ulpadh Parakh',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2E7D32),
            brightness: Brightness.light,
          ),
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/admin': (context) => const AdminDashboard(),
          '/dealer': (context) => const DealerDashboard(),
          '/': (context) => const HomeScreen(),
          '/camera': (context) => const CameraScanScreen(),
          '/voice': (context) => const VoiceBotScreen(),
          '/decision': (context) => const DecisionCardScreen(),
        },
      ),
    );
  }
}
