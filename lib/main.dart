import 'package:flutter/material.dart';
import 'package:postapitask/providers/login_provider.dart';
import 'package:postapitask/providers/post_provider.dart';
import 'package:postapitask/providers/user_provider.dart';
import 'package:postapitask/utils/routes.dart';
import 'package:postapitask/utils/routes_name.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => LoginProvider(),),
       ChangeNotifierProvider(create: (context) => UserProvider(),),
      ChangeNotifierProvider(create: (context) => PostProvider(),),
    ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: RoutesName.splash,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}

