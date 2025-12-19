import 'package:flutter/material.dart';
import '../../core/services/api_service.dart';

class AppProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  Map<String, dynamic>? userData;
  List<dynamic> transactions = [];
  bool isLoading = false;
  int? currentUserId; // حفظ الـ ID هنا مهم جداً

  Future<bool> login(String acc, String pass) async {
    isLoading = true; notifyListeners();
    try {
      final res = await _api.login(acc, pass);
      if (res['userId'] != null) {
        currentUserId = res['userId'];
        await refreshData();
        isLoading = false; notifyListeners();
        return true;
      }
    } catch (e) { debugPrint("Login Error: $e"); }
    isLoading = false; notifyListeners();
    return false;
  }

  Future<void> refreshData() async {
    if (currentUserId == null) return;
    userData = await _api.getUserDetails(currentUserId!);
    transactions = await _api.getTransactions(currentUserId!);
    notifyListeners();
  }

  // تنفيذ التحويل الفعلي
  Future<String> sendMoney(String toAcc, double amount) async {
    if (currentUserId == null) return "خطأ في الجلسة";

    isLoading = true;
    notifyListeners();

    try {
      final res = await _api.transfer(currentUserId!, toAcc, amount);

      // ✅ نوقف التحميل في كل الحالات
      isLoading = false;
      notifyListeners();

      if (res['newBalance'] != null || (res['message'] != null && res['message'].toString().contains("successful"))) {
        await refreshData();
        return "تم التحويل بنجاح";
      } else {
        // هنا هيرجع رسالة "Insufficient balance" من السيرفر
        return res['message'] ?? "فشل التحويل";
      }
    } catch (e) {
      isLoading = false;
      notifyListeners();
      return "حدث خطأ غير متوقع";
    }
  }


  void logout() {
    userData = null;
    currentUserId = null;
    transactions = [];
    notifyListeners();
  }
}