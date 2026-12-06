import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  final _box = GetStorage();
  static const _kLoggedIn = 'isLoggedIn';
  static const _kEmail = 'userEmail';
  static const _kDark = 'isDarkMode';
  static const _kLang = 'langCode';
  static const _kFavs = 'favoriteIds';
  static const _kBookings = 'bookingIds';

  bool get isLoggedIn => _box.read<bool>(_kLoggedIn) ?? false;
  String get userEmail => _box.read<String>(_kEmail) ?? '';
  bool get isDarkMode => _box.read<bool>(_kDark) ?? false;
  String get langCode => _box.read<String>(_kLang) ?? 'ar';
  List<String> get favoriteIds => (_box.read<List>(_kFavs) ?? []).map((e) => e.toString()).toList();
  List<String> get bookingIds => (_box.read<List>(_kBookings) ?? []).map((e) => e.toString()).toList();

  Future<void> setLoggedIn(bool v, {String email = ''}) async {
    await _box.write(_kLoggedIn, v);
    await _box.write(_kEmail, email);
  }

  Future<void> setDarkMode(bool v) => _box.write(_kDark, v);
  Future<void> setLangCode(String code) => _box.write(_kLang, code);
  Future<void> saveFavorites(List<String> ids) => _box.write(_kFavs, ids);
  Future<void> saveBookings(List<String> ids) => _box.write(_kBookings, ids);
  Future<void> clearAuth() async {
    await _box.remove(_kLoggedIn);
    await _box.remove(_kEmail);
  }
}
