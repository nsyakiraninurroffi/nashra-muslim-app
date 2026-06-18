import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'firebase_options.dart';

import 'repository/shalat_repository.dart';
import 'repository/doa_repository.dart';
import 'repository/quran_repository.dart';
import 'viewmodel/shalat_view_model.dart';
import 'viewmodel/chat_view_model.dart';
import 'viewmodel/doa_view_model.dart';
import 'viewmodel/quran_view_model.dart';
import 'viewmodel/qibla_view_model.dart';
import 'services/gemini_service.dart';
import 'screens/splash_screen.dart';
import 'view/home_page.dart';
import 'view/shalat_page.dart';
import 'view/quran_page.dart';
import 'view/about_page.dart';
import 'view/ramadhan_page.dart';
import 'screens/chat_screen.dart';
import 'view/profile_page.dart';
import 'repository/auth_repository.dart';
import 'repository/user_repository.dart';
import 'viewmodel/auth_view_model.dart';
import 'viewmodel/user_view_model.dart';
import 'constants/colors.dart';
import 'constants/app_theme.dart';
import 'components/app_bottom_nav.dart';
import 'view/doa_page.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Locale for DateFormat('id_ID')
  await initializeDateFormatting('id_ID', null);
  
  // Initialize Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase init error (or not configured): $e');
  }

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark.copyWith(
    statusBarColor: Colors.transparent,
  ));

  runApp(
    MultiProvider(
      providers: [
        // Repositories
        Provider(create: (_) => ShalatRepository()),
        Provider(create: (_) => DoaRepository()),
        Provider(create: (_) => QuranRepository()),
        Provider(create: (_) => AuthRepository()),
        Provider(create: (_) => UserRepository()),
        Provider(
          create: (_) => GeminiService('AIzaSyDZMoDjqDm1C7jFFo2OmXTOyGLmHIyNL3I'),
        ),

        // ViewModels
        ChangeNotifierProvider(
          create: (ctx) => AuthViewModel(ctx.read<AuthRepository>()),
        ),
        ChangeNotifierProvider(
          create: (ctx) => UserViewModel(ctx.read<UserRepository>()),
        ),
        ChangeNotifierProvider(
          create: (ctx) => ShalatViewModel(ctx.read<ShalatRepository>()),
        ),
        ChangeNotifierProvider(
          create: (ctx) => DoaViewModel(ctx.read<DoaRepository>()),
        ),
        ChangeNotifierProvider(
          create: (ctx) => QuranViewModel(ctx.read<QuranRepository>()),
        ),
        ChangeNotifierProvider(
          create: (ctx) => ChatViewModel(ctx.read<GeminiService>()),
        ),
        ChangeNotifierProvider(
          create: (_) => QiblaViewModel(),
        ),
      ],
      child: const NashraApp(),
    ),
  );
}

class NashraApp extends StatelessWidget {
  const NashraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nashra Muslim App',
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}

// ─── Main Bottom Navigation ────────────────────────────────────────────────
class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const QuranPage(),
    const ChatScreen(),
    const ShalatPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}