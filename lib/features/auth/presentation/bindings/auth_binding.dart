import 'package:get/get.dart';
import '../../../../core/storage/storage_service.dart';
import '../../data/auth_repository.dart';
import '../controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AuthRepository(Get.find<StorageService>()));
    Get.lazyPut(() => AuthController(Get.find<AuthRepository>(), Get.find<StorageService>()));
  }
}
