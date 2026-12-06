import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../domain/property_model.dart';
import '../controllers/property_controller.dart';

class PropertyDetailsScreen extends StatelessWidget {
  final PropertyModel item;
  const PropertyDetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PropertyController>();
    final lang = Get.find<AuthController>().lang;
    return Scaffold(
      appBar: AppBar(
        title: Text('details'.tr),
        actions: [
          Obx(() => IconButton(
            icon: Icon(ctrl.isFav(item.id) ? Icons.favorite : Icons.favorite_border, color: Colors.redAccent),
            onPressed: () => ctrl.toggleFavorite(item.id),
          )),
        ],
      ),
      body: Obx(() {
        final l = lang.value;
        final booked = ctrl.isBooked(item.id);
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              height: 170,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppTheme.navy, Color(0xFF1E4976)]),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Center(child: Icon(Icons.villa_rounded, size: 76, color: AppTheme.amber)),
            ),
            const SizedBox(height: 16),
            Text(item.title(l), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Row(children: [
              const Icon(Icons.location_on_outlined, size: 18, color: AppTheme.amber),
              const SizedBox(width: 4),
              Text(item.city(l), style: const TextStyle(color: Colors.grey)),
            ]),
            const SizedBox(height: 16),
            Row(children: [
              _chip(Icons.bed_outlined, '${item.rooms} ${'rooms'.tr}'),
              const SizedBox(width: 10),
              _chip(Icons.square_foot, '${item.area} ${'area'.tr}'),
              const SizedBox(width: 10),
              _chip(Icons.person_outline, item.owner),
            ]),
            const Spacer(),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('${item.price} ${'per_month'.tr}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.amber)),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: booked ? Colors.red : AppTheme.navy,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                ),
                onPressed: () => ctrl.toggleBooking(item.id),
                icon: Icon(booked ? Icons.cancel_outlined : Icons.calendar_month),
                label: Text(booked ? 'cancel_booking'.tr : 'book_now'.tr),
              ),
            ]),
          ]),
        );
      }),
    );
  }

  Widget _chip(IconData ic, String txt) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.withValues(alpha: 0.3)), borderRadius: BorderRadius.circular(12)),
      child: Column(children: [
        Icon(ic, size: 20, color: AppTheme.amber),
        const SizedBox(height: 4),
        Text(txt, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12)),
      ]),
    ),
  );
}
