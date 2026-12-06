import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import '../storage/storage_service.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final storage = Get.find<StorageService>();
    if (!storage.isLoggedIn) return const RouteSettings(name: '/login');
    return null;
  }
}
