import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class LauncherHelper {
  LauncherHelper._();

  static Future<void> makePhoneCall(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final Uri launchUri = Uri(scheme: 'tel', path: cleanPhone);
    try {
      await launchUrl(launchUri);
    } catch (e) {
      try {
        await launchUrl(launchUri, mode: LaunchMode.externalApplication);
      } catch (e2) {
        Get.snackbar('خطأ', 'تعذر فتح تطبيق الاتصال: $e2');
      }
    }
  }

  static Future<void> openWhatsApp(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final Uri whatsappUri = Uri.parse('https://wa.me/$cleanPhone');
    try {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      Get.snackbar('خطأ', 'تعذر فتح تطبيق واتساب: $e');
    }
  }
}
