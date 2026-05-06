import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
// ✅ Supabase-la irundhu User-ah hide panniyachu to fix ambiguous import
import 'package:supabase_flutter/supabase_flutter.dart' hide User;
import 'screens/login_screen.dart';
import 'screens/main_container.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Firebase First
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 2. Initialize Supabase Second
  await Supabase.initialize(
    url: 'https://dupdhdvyvqxyetzadxvw.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImR1cGRoZHZ5dnF4eWV0emFkeHZ3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA4MjI5MTAsImV4cCI6MjA4NjM5ODkxMH0.rhdzBfTukU6ny-O2Gt3mHG5ac79k6Jc6CBTkpRD3mBM',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ProCam Hire',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Logic: Firebase Auth state-ah follow panrom
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          return const MainContainer(); // Success na automatic-ah inga pogum
        }
        return const LoginScreen();
      },
    );
  }
}
