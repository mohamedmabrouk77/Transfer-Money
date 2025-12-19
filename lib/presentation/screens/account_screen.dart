import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class AccountScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppProvider>().userData;

    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFFD80000), title: Text("تفاصيل الحساب")),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              Card(
                elevation: 5,
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("حساب توفير", style: TextStyle(color: Colors.red[900], fontSize: 18)),
                            SizedBox(height: 10),
                            Text("${user?['balance'] ?? '0.00'} SDG", style: TextStyle(color: Colors.green, fontSize: 24, fontWeight: FontWeight.bold)),
                            Text("الحساب - ${user?['accountNumber']}", style: TextStyle(color: Colors.brown)),
                          ],
                        ),
                      ),
                      Icon(Icons.shopping_bag, size: 80, color: Color(0xFFD80000)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}