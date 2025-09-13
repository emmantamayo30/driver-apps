import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 🔑 Firebase imports
import 'package:firebase_core/firebase_core.dart';

// App imports
import 'package:DriverApp/queue_screen.dart';
import 'package:DriverApp/welcome_login_screen.dart';
import 'landing_screen.dart';
import 'operator_activation.dart';
import 'operator_signin.dart';
import 'qr_scanner_screen.dart';
import 'profile_screen.dart';
import 'profile_model.dart';
import 'login_screen.dart';
import 'reset_password_screen.dart';
import 'edit_profile.dart';


import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print("✅ Firebase initialized successfully");
  } catch (e) {
    print("🔥 Firebase init error: $e");
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => ProfileModel(),
      child: const DriverApp(),
    ),
  );
}

class DefaultFirebaseOptions {
  static FirebaseOptions? get currentPlatform => null;
}

class DriverApp extends StatelessWidget {
  const DriverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TrikeGO',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/login', // 👈 starts with driver login
      routes: {
        // DRIVER FLOW
        '/login': (_) => const LoginScreen(),
        '/welcome': (_) => const WelcomeLoginScreen(),
        '/activation': (_) => ActivationScreen(role: "driver"),
        '/main': (_) => const MainPage(),
        '/queue': (_) => const QueueScreen(),
        '/reset': (_) => const ResetPasswordScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/editProfile': (_) => const EditProfileScreen(),

        // OPERATOR FLOW
        '/operatorLogin': (_) => const OperatorSignInScreen(),
        '/operatorActivation': (_) => ActivationScreen(role: "operator"),
        '/operatorMain': (_) => const OperatorMainPage(),
      },
    );
  }
}


class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    LandingScreen(),
    QrScannerScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        shape: const CircleBorder(),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const QrScannerScreen(),
            ),
          );
        },
        child: const Icon(Icons.qr_code, color: Colors.black, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      height: 70,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          /// Map
          InkWell(
            onTap: () => setState(() => _currentIndex = 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map,
                  color: _currentIndex == 0 ? Colors.blue : Colors.black54,
                ),
                const SizedBox(height: 2),
                Text(
                  "MAP",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _currentIndex == 0 ? Colors.blue : Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          /// Scan QR Text
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              SizedBox(height: 28),
              Text(
                "SCAN QR TO ENTER\nQUEUE",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),

          /// Profile
          InkWell(
            onTap: () => setState(() => _currentIndex = 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person,
                  color: _currentIndex == 2 ? Colors.blue : Colors.black54,
                ),
                const SizedBox(height: 2),
                Text(
                  "PROFILE",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _currentIndex == 2 ? Colors.blue : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class OperatorMainPage extends StatelessWidget {
  const OperatorMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Operator Main")),
      body: const Center(
        child: Text("Welcome, Operator!"),
      ),
    );
  }
}
