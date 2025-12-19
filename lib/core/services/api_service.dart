import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://enterprise-backend-dev.runasp.net/api/Banking";

  // تسجيل مستخدم جديد
  Future<Map<String, dynamic>> register(Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      debugPrint("Register Request: ${jsonEncode(data)}");
      debugPrint("Register Response: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        // لو حصل خطأ من السيرفر (مثل Validation Error)
        final res = jsonDecode(response.body);
        return {
          "message": res['message'] ?? "حدث خطأ في التسجيل",
          "errors": res['errors'] ?? {}
        };
      }
    } catch (e) {
      debugPrint("Register Exception: $e");
      return {"message": "فشل الاتصال بالسيرفر"};
    }
  }

  // تسجيل دخول
  Future<Map<String, dynamic>> login(String acc, String pass) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"accountNumber": acc, "password": pass}),
      );

      debugPrint("Login Request: ${jsonEncode({"accountNumber": acc, "password": pass})}");
      debugPrint("Login Response: ${response.body}");

      if (response.statusCode == 200) return jsonDecode(response.body);
      return {"message": "خطأ في تسجيل الدخول"};
    } catch (e) {
      debugPrint("Login Exception: $e");
      return {"message": "فشل الاتصال بالسيرفر"};
    }
  }

  // البحث عن حساب
  Future<Map<String, dynamic>> searchAccount(String query, int currentUserId) async {
    try {
      // 1. تنظيف الرقم من أي مسافات
      final cleanQuery = query.trim();

      // 2. بناء الرابط بشكل رسمي (أضمن من الـ String)
      final uri = Uri.parse(baseUrl + "/search").replace(queryParameters: {
        'query': cleanQuery,
        'currentUserId': currentUserId.toString(),
      });

      debugPrint("Full Search URL: $uri"); // بص على الـ Debug Console هتلاقي الرابط ظهر

      final response = await http.get(
        uri,
        headers: {"Accept": "application/json"},
      );

      debugPrint("Response Status: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {};
      }
    } catch (e) {
      debugPrint("Search Error Exception: $e");
      return {};
    }
  }

  // التحويل بالجاسون اللي إنت بعته بالظبط
  Future<Map<String, dynamic>> transfer(int senderId, String receiverAcc, double amount) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/transfer"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "senderId": senderId,
          "receiverAccountNumber": receiverAcc.trim(),
          "amount": amount
        }),
      );

      // ✅ التعديل هنا: لو الرد مش JSON (زي حالة الرصيد غير كافي)
      if (response.statusCode != 200) {
        return {"message": response.body}; // هيرجع كلمة Insufficient balance
      }

      return jsonDecode(response.body);
    } catch (e) {
      return {"message": "حدث خطأ في الشبكة"};
    }
  }

  // جلب البيانات الشخصية
  Future<Map<String, dynamic>> getUserDetails(int userId) async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/user-details/$userId"));
      if (response.statusCode == 200) return jsonDecode(response.body);
      return {};
    } catch (e) {
      debugPrint("GetUserDetails Exception: $e");
      return {};
    }
  }

  // جلب المعاملات
  Future<List<dynamic>> getTransactions(int userId) async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/transactions/$userId"));
      if (response.statusCode == 200) return jsonDecode(response.body);
      return [];
    } catch (e) {
      debugPrint("GetTransactions Exception: $e");
      return [];
    }
  }
}
