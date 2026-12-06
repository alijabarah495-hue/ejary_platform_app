import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/storage/storage_service.dart';
import '../../data/auth_repository.dart';

class AuthController extends GetxController {
  final AuthRepository _repo;
  final StorageService _storage;
  AuthController(this._repo, this._storage);

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxBool isDark = false.obs;
  final RxString lang = 'ar'.obs;

  @override
  void onInit() {
    super.onInit();
    isDark.value = _storage.isDarkMode;
    lang.value = _storage.langCode;
  }

  Future<void> toggleTheme() async {
    isDark.value = !isDark.value;
    await _storage.setDarkMode(isDark.value);
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> toggleLanguage() async {
    lang.value = lang.value == 'ar' ? 'en' : 'ar';
    await _storage.setLangCode(lang.value);
    Get.updateLocale(Locale(lang.value));
  }

  Future<void> login(String email, String password) async {
    errorMessage.value = '';
    isLoading.value = true;
    final ok = await _repo.login(email, password);
    isLoading.value = false;
    if (ok) {
      Get.offAllNamed('/home');
    } else {
      errorMessage.value = 'err_fields'.tr;
    }
  }

  Future<void> logout() async {
    await _repo.logout();
    Get.offAllNamed('/login');
  }
}
