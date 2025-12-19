import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class ManualInputScreen extends StatelessWidget {
  final Map<String, dynamic> accountData;
  final amountController = TextEditingController();

  ManualInputScreen({super.key, required this.accountData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD80000),
        title: const Text("تأكيد التحويل"),
        centerTitle: true,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // عرض بيانات الحساب اللي رجعت من السيرفر
              _buildBox(
                  "رقم الحساب", accountData['shortNumber']?.toString() ?? ""),
              _buildBox("الاسم", accountData['name']?.toString() ?? ""),
              _buildBox(
                  "الرقم المرجعي", accountData['refNumber']?.toString() ?? ""),
              _buildBox(
                  "نوع الحساب", accountData['accountType']?.toString() ?? ""),

              const SizedBox(height: 30),

              // خانة إدخال المبلغ
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
                decoration: InputDecoration(
                  labelText: "المبلغ المراد تحويله (SDG)",
                  labelStyle: const TextStyle(fontSize: 16, color: Colors.grey),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15)),
                  prefixIcon: const Icon(Icons.money, color: Colors.green),
                ),
              ),

              const SizedBox(height: 40),

              // زرار الإرسال مع حالة التحميل
              context
                  .watch<AppProvider>()
                  .isLoading
                  ? const CircularProgressIndicator(color: Color(0xFFD80000))
                  : Container(
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE53935), Color(0xFFB71C1C)],
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () async {
                    if (amountController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text(
                              "يرجى إدخال المبلغ أولاً"))
                      );
                      return;
                    }

                    // تنفيذ عملية التحويل الفعلية للسيرفر
                    final res = await context.read<AppProvider>().sendMoney(
                        accountData['shortNumber'].toString(),
                        double.parse(amountController.text)
                    );

                    _showResult(context, res);
                  },
                  child: const Text(
                    "ارسال الآن",
                    style: TextStyle(color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ويدجت عرض البيانات بشكل منظم
  Widget _buildBox(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Text(value, style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  // إظهار نتيجة العملية في Alert Dialog
  void _showResult(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) =>
          AlertDialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            title: const Text("حالة العملية", textAlign: TextAlign.center),
            content: Text(message, textAlign: TextAlign.center),
            actions: [
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFD80000)),
                  onPressed: () {
                    Navigator.pop(c); // قفل الديالوج أولاً

                    if (message.contains("بنجاح")) {
                      // ✅ التعديل هنا: يرجع للهوم ويمسح اللي فات عشان الأمان
                      Navigator.pushNamedAndRemoveUntil(
                          context, '/home', (route) => false);
                    } else {
                      // لو فشل (رصيد غير كافي مثلاً) يفضل في مكانه عشان يعدل المبلغ
                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                      "موافق", style: TextStyle(color: Colors.white)),
                ),
              )
            ],
          ),
    );
  }
}