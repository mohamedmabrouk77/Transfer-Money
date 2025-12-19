import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppProvider>().userData;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFFD80000),
        leading: Icon(Icons.power_settings_new),
        title: Text("bankak", style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [IconButton(icon: Icon(Icons.notifications), onPressed: () {})],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(15),
              child: Align(alignment: Alignment.centerRight, child: Text("مساء الخير، ${user?['fullName'] ?? 'Ali Osman'}", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 3,
                padding: EdgeInsets.all(10),
                mainAxisSpacing: 10, crossAxisSpacing: 10,
                children: [
                  _btn(context, "تحويلات", Icons.sync, '/transfer'),
                  _btn(context, "دفع فواتير", Icons.receipt_long, '/bills'),
                  _btn(context, "تفاصيل الحساب", Icons.person_search, '/account'),
                  _btn(context, "سحب بدون بطاقة", Icons.atm, null),
                  _btn(context, "بنكك PAY", Icons.qr_code_scanner, null),
                  _btn(context, "طلب الودائع الاستثمارية", Icons.savings, null),
                  _btn(context, "ادارة المستفيدين", Icons.person_add, '/beneficiaries'),
                  _btn(context, "المعاملات السابقة", Icons.calendar_month, '/transactions'),
                  _btn(context, "ادارة البطاقات", Icons.credit_card, null),
                  _btn(context, "طلبات", Icons.edit_note, null),
                  _btn(context, "امر دفع دائم", Icons.list_alt, null),
                  _btn(context, "الضبط", Icons.settings, '/profile'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _btn(BuildContext context, String label, IconData icon, String? route) {
    return InkWell(
      onTap: () => route != null ? Navigator.pushNamed(context, route) : null,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFFE53935), Color(0xFFB71C1C)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 4))],
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          SizedBox(height: 5),
          Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}