import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/providers/app_provider.dart';
import 'presentation/router/app_router.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.red, fontFamily: 'Cairo'),
        initialRoute: '/splash',
        onGenerateRoute: AppRouter.generateRoute,
      ),
    ),
  );
}