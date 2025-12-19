import 'package:flutter/material.dart';

class BillPaymentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFFD80000), title: Text("دفع فواتير")),
      body: ListView(
        children: [
          ListTile(leading: Icon(Icons.bolt, color: Colors.red), title: Text("الكهرباء")),
          ListTile(leading: Icon(Icons.phone, color: Colors.red), title: Text("الاتصالات")),
        ],
      ),
    );
  }
}