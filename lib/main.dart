import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:school2ai/app_user.dart';
import 'package:school2ai/splash_screen.dart';

late Box<AppUser> boxUser;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  if (!Hive.isAdapterRegistered(AppUserAdapter().typeId)) {
    Hive.registerAdapter(AppUserAdapter());
  }

  boxUser = await Hive.openBox<AppUser>('userBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School2AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
