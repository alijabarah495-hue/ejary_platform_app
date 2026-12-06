import 'package:get/get.dart';
import '../../../../core/storage/storage_service.dart';
import '../../data/property_repository.dart';
import '../controllers/property_controller.dart';

class PropertyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PropertyRepository());
    Get.lazyPut(() => PropertyController(Get.find<PropertyRepository>(), Get.find<StorageService>()));
  }
}
