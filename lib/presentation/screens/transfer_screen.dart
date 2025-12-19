import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/api_service.dart';
import '../providers/app_provider.dart';
import 'manual_input_screen.dart';

class TransferScreen extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFFD80000), title: const Text("تحويل")),
      body: Column(
        children: [
          Container(width: double.infinity, padding: const EdgeInsets.all(15), color: const Color(0xFFD80000),
              child: const Text("تحويل لحسابات بنك الخرطوم", textAlign: TextAlign.center, style: TextStyle(color: Colors.white))),
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              controller: searchController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "أدخل رقم الحساب (7 أرقام)",
                prefixIcon: const Icon(Icons.search, color: Colors.red),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size(150, 45)),
            onPressed: () async {
              final provider = context.read<AppProvider>();
              final query = searchController.text.trim();

              if (query.isEmpty) return;

              final result = await ApiService().searchAccount(query, provider.currentUserId!);

              // ✅ التعديل هنا: السيرفر بيبعت 'shortNumber' مش 'accountNumber'
              if (result.isNotEmpty && result['shortNumber'] != null) {
                Navigator.push(context, MaterialPageRoute(
                    builder: (_) => ManualInputScreen(accountData: result)
                ));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("لم يتم العثور على الحساب"))
                );
              }
            },
            child: const Text("ارسال", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }
}