import 'package:flutter/material.dart';

class BeneficiariesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFFD80000), title: Text("ادارة المستفيدين")),
      body: Center(child: Text("قائمة المستفيدين")),
      floatingActionButton: FloatingActionButton(backgroundColor: Colors.red, child: Icon(Icons.add), onPressed: () {}),
    );
  }
}