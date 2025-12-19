import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppProvider>().userData;
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFFD80000), title: Text("الضبط")),
      body: Column(
        children: [
          ListTile(leading: Icon(Icons.person), title: Text(user?['fullName'] ?? ""), subtitle: Text(user?['accountNumber'] ?? "")),
          Divider(),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text("تسجيل الخروج", style: TextStyle(color: Colors.red)),
            onTap: () {
              context.read<AppProvider>().logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}