import '../domain/property_model.dart';

class PropertyRepository {
  final List<PropertyModel> _items = [
    const PropertyModel(
      id: '1', titleAr: 'شقة فاخرة بإطلالة بحرية', titleEn: 'Luxury Sea-View Apartment',
      cityAr: 'الرياض - حي الملقا', cityEn: 'Riyadh - Al Malqa',
      type: 'apartment', price: 4500, rooms: 3, area: 165, owner: 'عبدالله القحطاني',
    ),
    const PropertyModel(
      id: '2', titleAr: 'فيلا عائلية مع حديقة خاصة', titleEn: 'Family Villa with Private Garden',
      cityAr: 'جدة - حي الشاطئ', cityEn: 'Jeddah - Al Shati',
      type: 'villa', price: 9500, rooms: 5, area: 340, owner: 'سارة الغامدي',
    ),
    const PropertyModel(
      id: '3', titleAr: 'مكتب تنفيذي مجهز بالكامل', titleEn: 'Fully Furnished Executive Office',
      cityAr: 'الخبر - الكورنيش', cityEn: 'Khobar - Corniche',
      type: 'office', price: 6200, rooms: 4, area: 190, owner: 'شركة النخبة العقارية',
    ),
    const PropertyModel(
      id: '4', titleAr: 'شقة مودرن قرب الجامعة', titleEn: 'Modern Apartment Near University',
      cityAr: 'الدمام - الفيصلية', cityEn: 'Dammam - Al Faisaliyah',
      type: 'apartment', price: 3200, rooms: 2, area: 120, owner: 'خالد الدوسري',
    ),
  ];

  Future<List<PropertyModel>> fetchProperties() async {
    await Future.delayed(const Duration(milliseconds: 350));
    return List.unmodifiable(_items);
  }

  Future<void> addProperty(PropertyModel item) async {
    _items.insert(0, item);
  }
}
