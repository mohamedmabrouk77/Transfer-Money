import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class LoginScreen extends StatelessWidget {
  final acc = TextEditingController();
  final pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD80000),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(30),
          child: Column(
            children: [
              Text("bankak", style: TextStyle(fontSize: 50, color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
              SizedBox(height: 30),
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text("تسجيل الدخول", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFD80000))),
                      TextField(controller: acc, decoration: InputDecoration(labelText: "رقم الحساب")),
                      TextField(controller: pass, obscureText: true, decoration: InputDecoration(labelText: "كلمة المرور")),
                      SizedBox(height: 25),
                      context.watch<AppProvider>().isLoading
                          ? CircularProgressIndicator()
                          : ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFD80000), minimumSize: Size(double.infinity, 50)),
                        onPressed: () async {
                          bool ok = await context.read<AppProvider>().login(acc.text, pass.text);
                          if (ok) Navigator.pushReplacementNamed(context, '/home');
                          else ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("فشل الدخول")));
                        },
                        child: Text("دخول", style: TextStyle(color: Colors.white)),
                      ),
                      TextButton(onPressed: () => Navigator.pushNamed(context, '/register'), child: Text("فتح حساب جديد")),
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