import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/home_screen.dart';
import '../screens/transfer_screen.dart';
import '../screens/transactions_screen.dart';
import '../screens/register_screen.dart';
import '../screens/account_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/bill_payment_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings s) {
    switch (s.name) {
      case '/splash': return MaterialPageRoute(builder: (_) => SplashScreen());
      case '/': return MaterialPageRoute(builder: (_) => LoginScreen());
      case '/register': return MaterialPageRoute(builder: (_) => RegisterScreen());
      case '/home': return MaterialPageRoute(builder: (_) => HomeScreen());
      case '/transfer': return MaterialPageRoute(builder: (_) => TransferScreen());
      case '/transactions': return MaterialPageRoute(builder: (_) => TransactionsScreen());
      case '/account': return MaterialPageRoute(builder: (_) => AccountScreen());
      case '/profile': return MaterialPageRoute(builder: (_) => ProfileScreen());
      case '/bills': return MaterialPageRoute(builder: (_) => BillPaymentScreen());
      default: return MaterialPageRoute(builder: (_) => LoginScreen());
    }
  }
}