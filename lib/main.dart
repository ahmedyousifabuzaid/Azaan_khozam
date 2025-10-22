import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:khozam/Modal/auth.dart';
import 'package:provider/provider.dart';
import 'package:khozam/views/Pages/home.dart';
import 'package:khozam/Modal/modal.dart';
import 'package:khozam/views/Pages/login.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AndroidAlarmManager.initialize();

  final bool isLoggedIn = await AuthService().getLogin();

  initializeDateFormatting('ar_AR', null).then((_) {
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => Modal()),
          ChangeNotifierProvider(create: (context) => Modalaudio()),
        ],
        child: Azaan(isLoggedIn: isLoggedIn),
      ),
    );
  });
}

class Azaan extends StatelessWidget {
  final bool isLoggedIn;
  const Azaan({super.key, required this.isLoggedIn});

  @override
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Color.fromRGBO(241, 241, 241, 1),
      ),
      home: isLoggedIn ? Home() : LoginPage(),
      routes: {'Loginpage': (context) => LoginPage()},
    );
  }
}
