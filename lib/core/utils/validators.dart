class Validators {
  static String? validateAccount(String? value) {
    if (value == null || value.isEmpty) return "يرجى إدخال رقم الحساب";
    if (value.length != 7) return "رقم الحساب يجب أن يكون 7 أرقام";
    return null;
  }

  static String? validateAmount(String? value) {
    if (value == null || value.isEmpty) return "يرجى إدخال المبلغ";
    final amount = double.tryParse(value);
    if (amount == null || amount <= 0) return "يرجى إدخال مبلغ صحيح";
    return null;
  }
}