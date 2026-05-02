class PaymentService {
  static Future<bool> processPayment(double amount) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
  