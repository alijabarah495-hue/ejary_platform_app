import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController(text: 'ali@ejary.com');
  final _pass = TextEditingController(text: '123456');
  bool _hide = true;

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          Obx(() => TextButton.icon(
            onPressed: ctrl.toggleLanguage,
            icon: const Icon(Icons.language),
            label: Text(ctrl.lang.value == 'ar' ? 'EN' : 'AR'),
          )),
          Obx(() => IconButton(
            onPressed: ctrl.toggleTheme,
            icon: Icon(ctrl.isDark.value ? Icons.light_mode : Icons.dark_mode),
          )),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: AppTheme.navy,
                  child: const Icon(Icons.apartment_rounded, color: AppTheme.amber, size: 36),
                ),
                const SizedBox(height: 14),
                Text('app_title'.tr, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text('subtitle'.tr, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 20),
                TextField(
                  controller: _email,
                  decoration: InputDecoration(
                    labelText: 'email'.tr, prefixIcon: const Icon(Icons.email_outlined), border: const OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _pass,
                  obscureText: _hide,
                  decoration: InputDecoration(
                    labelText: 'password'.tr,
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_hide ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => _hide = !_hide),
                    ),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Obx(() => ctrl.errorMessage.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(ctrl.errorMessage.value, style: const TextStyle(color: Colors.red)),
                      )),
                Obx(() => SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: AppTheme.navy, foregroundColor: Colors.white),
                    onPressed: ctrl.isLoading.value ? null : () => ctrl.login(_email.text, _pass.text),
                    child: ctrl.isLoading.value
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : Text('enter'.tr),
                  ),
                )),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
