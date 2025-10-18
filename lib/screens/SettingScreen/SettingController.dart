import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constant/Appkey.dart';

class SettingController extends GetxController {
  var isPremium = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadPremiumStatus();
  }

  Future<void> loadPremiumStatus() async {
    final prefs = await SharedPreferences.getInstance();
    isPremium.value = prefs.getBool("isPremium") ?? false;
  }

  Future<void> togglePremium(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    isPremium.value = value;
    await prefs.setBool("isPremium", value);
  }

  openPrivacy() async {
    final Uri url = Uri.parse(privacyLink);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  openTerms() async {
    final Uri url = Uri.parse(termsLink);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
