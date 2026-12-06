import 'package:get/get.dart';
import '../../../../core/storage/storage_service.dart';
import '../../data/property_repository.dart';
import '../../domain/property_model.dart';

class PropertyController extends GetxController {
  final PropertyRepository _repo;
  final StorageService _storage;
  PropertyController(this._repo, this._storage);

  final RxList<PropertyModel> properties = <PropertyModel>[].obs;
  final RxList<String> favoriteIds = <String>[].obs;
  final RxList<String> bookingIds = <String>[].obs;
  final RxInt currentTab = 0.obs;
  final RxString selectedType = 'all'.obs;
  final RxString searchQuery = ''.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    favoriteIds.assignAll(_storage.favoriteIds);
    bookingIds.assignAll(_storage.bookingIds);
    loadProperties();
  }

  Future<void> loadProperties() async {
    isLoading.value = true;
    properties.assignAll(await _repo.fetchProperties());
    isLoading.value = false;
  }

  List<PropertyModel> get filtered {
    final q = searchQuery.value.trim().toLowerCase();
    return properties.where((p) {
      final typeOk = selectedType.value == 'all' || p.type == selectedType.value;
      final qOk = q.isEmpty ||
          p.titleAr.toLowerCase().contains(q) ||
          p.titleEn.toLowerCase().contains(q) ||
          p.cityAr.toLowerCase().contains(q) ||
          p.cityEn.toLowerCase().contains(q);
      return typeOk && qOk;
    }).toList();
  }

  List<PropertyModel> get favoritesList =>
      properties.where((p) => favoriteIds.contains(p.id)).toList();

  List<PropertyModel> get bookingsList =>
      properties.where((p) => bookingIds.contains(p.id)).toList();

  bool isFav(String id) => favoriteIds.contains(id);
  bool isBooked(String id) => bookingIds.contains(id);

  Future<void> toggleFavorite(String id) async {
    if (isFav(id)) { favoriteIds.remove(id); } else { favoriteIds.add(id); }
    await _storage.saveFavorites(favoriteIds.toList());
  }

  Future<void> toggleBooking(String id) async {
    if (isBooked(id)) {
      bookingIds.remove(id);
    } else {
      bookingIds.add(id);
      Get.snackbar('app_title'.tr, 'booked_ok'.tr);
    }
    await _storage.saveBookings(bookingIds.toList());
  }

  Future<void> addNew(String title, String city, int price, String type) async {
    if (title.trim().isEmpty || price <= 0) return;
    await _repo.addProperty(PropertyModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      titleAr: title.trim(), titleEn: title.trim(),
      cityAr: city.trim().isEmpty ? 'الرياض' : city.trim(),
      cityEn: city.trim().isEmpty ? 'Riyadh' : city.trim(),
      type: type, price: price, rooms: 3, area: 150,
      owner: _storage.userEmail.isEmpty ? 'مالك عقار' : _storage.userEmail,
    ));
    await loadProperties();
  }
}
