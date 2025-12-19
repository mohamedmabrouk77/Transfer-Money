import 'package:flutter/material.dart';
import '../../core/services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final accountController = TextEditingController();
  final referenceController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFD80000),
        title: const Text("فتح حساب جديد", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        elevation: 0,
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const Icon(
                Icons.account_balance_outlined,
                size: 90,
                color: Color(0xFFD80000),
              ),
              const SizedBox(height: 10),
              const Text(
                "أهلاً بك في بنكك",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFD80000)),
              ),
              const SizedBox(height: 30),

              _buildModernInput(nameController, "الاسم الكامل (كما في الهوية)", Icons.person_outline),
              _buildModernInput(accountController, "رقم الحساب (7 أرقام)", Icons.numbers_outlined, isNumber: true),
              _buildModernInput(referenceController, "الرقم المرجعي (16 رقم)", Icons.vpn_key_outlined, isNumber: true),
              _buildModernInput(passwordController, "كلمة المرور", Icons.lock_outline, obscure: true),

              const SizedBox(height: 40),

              // زرار "شيك" الجديد
              isLoading
                  ? const CircularProgressIndicator(color: Color(0xFFD80000))
                  : Container(
                width: double.infinity,
                height: 55,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFD80000), Color(0xFFA00000)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                  ),
                  onPressed: _handleRegister,
                  child: const Text(
                    "فتح حساب جديد",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("لديك حساب بالفعل؟ سجل دخولك", style: TextStyle(color: Colors.grey)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleRegister() async {
    if (nameController.text.isEmpty ||
        accountController.text.length != 7 ||
        referenceController.text.length != 16 ||
        passwordController.text.length < 4) {
      _showMessage("يرجى التأكد من صحة البيانات (الحساب 7 والرجعي 16)");
      return;
    }

    setState(() => isLoading = true);

    try {
      final res = await ApiService().register({
        "FullName": nameController.text.trim(),
        "AccountNumber": accountController.text.trim(),
        "ReferenceNumber": referenceController.text.trim(),
        "AccountType": "Savings",
        "Password": passwordController.text,
        "DeviceId": "Mobile_Android_App"
      });

      if (!mounted) return;
      setState(() => isLoading = false);

      if (res['userId'] != null || (res['message'] != null && res['message'].toString().contains("success"))) {
        _showMessage("تم إنشاء الحساب بنجاح! يمكنك الآن تسجيل الدخول");
        Navigator.pop(context);
      } else {
        _showMessage(res['message'] ?? "خطأ في التسجيل، ربما الحساب موجود مسبقاً");
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      _showMessage("فشل الاتصال بالسيرفر، تأكد من الإنترنت");
    }
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, textAlign: TextAlign.center),
        backgroundColor: const Color(0xFFD80000),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildModernInput(
      TextEditingController controller,
      String label,
      IconData icon, {
        bool obscure = false,
        bool isNumber = false,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5, offset: const Offset(0, 2)),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          prefixIcon: Icon(icon, color: const Color(0xFFD80000)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.grey[200]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFFD80000), width: 2),
          ),
        ),
      ),
    );
  }
}
