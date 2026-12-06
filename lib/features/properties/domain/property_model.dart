class PropertyModel {
  final String id;
  final String titleAr;
  final String titleEn;
  final String cityAr;
  final String cityEn;
  final String type; // apartment, villa, office
  final int price;
  final int rooms;
  final int area;
  final String owner;

  const PropertyModel({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    required this.cityAr,
    required this.cityEn,
    required this.type,
    required this.price,
    required this.rooms,
    required this.area,
    required this.owner,
  });

  String title(String lang) => lang == 'ar' ? titleAr : titleEn;
  String city(String lang) => lang == 'ar' ? cityAr : cityEn;
}
