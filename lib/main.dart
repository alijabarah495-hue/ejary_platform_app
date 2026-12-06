import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'core/middleware/auth_middleware.dart';
import 'core/storage/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'core/translations/app_translations.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/presentation/bindings/auth_binding.dart';
import 'features/auth/presentation/controllers/auth_controller.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/properties/presentation/bindings/property_binding.dart';
import 'features/properties/presentation/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final storage = Get.put(StorageService(), permanent: true);
  Get.put(AuthRepository(storage), permanent: true);
  Get.put(AuthController(Get.find<AuthRepository>(), storage), permanent: true);
  runApp(EjaryApp(storage: storage));
}

class EjaryApp extends StatelessWidget {
  final StorageService storage;
  const EjaryApp({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'منصة إيجاري',
      debugShowCheckedModeBanner: false,
      translations: AppTranslations(),
      locale: Locale(storage.langCode),
      fallbackLocale: const Locale('ar'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: storage.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/home',
      getPages: [
        GetPage(name: '/login', page: () => const LoginScreen(), binding: AuthBinding()),
        GetPage(name: '/home', page: () => const HomeScreen(), binding: PropertyBinding(), middlewares: [AuthMiddleware()]),
      ],
    );
  }
}
