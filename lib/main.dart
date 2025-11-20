import 'package:flutter/material.dart';
import 'package:my_mobile_task/presentation/providers/post_provider.dart';
import 'package:my_mobile_task/presentation/screens/login/login_screen.dart';
import 'package:provider/provider.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(); 
  // PushNotificationService().initialize();
  
  runApp(
    ChangeNotifierProvider(
      create: (context) => PostsProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  title: 'Mobile App Task',
  debugShowCheckedModeBanner: false,   
  theme: ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    appBarTheme: const AppBarTheme(elevation: 0.5),
  ),
  home: const LoginScreen(),
);
  }
}