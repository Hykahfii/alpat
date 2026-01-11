import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'models/class_item.dart';
import 'models/profile_model.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 1. Init Hive
  await Hive.initFlutter();
  
  // 2. Register Adapters (Pastikan sudah run build_runner)
  Hive.registerAdapter(ClassItemAdapter());
  Hive.registerAdapter(ProfileModelAdapter());

  // 3. Open Boxes (Database)
  await Hive.openBox<ClassItem>('classes');
  await Hive.openBox<ProfileModel>('profile');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartClass',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.grey[100], // Background tidak putih polos
        textTheme: GoogleFonts.poppinsTextTheme(), // Font modern
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black87),
          titleTextStyle: TextStyle(
            color: Colors.black87, 
            fontSize: 20, 
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}