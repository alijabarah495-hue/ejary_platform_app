import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/storage/storage_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../domain/property_model.dart';
import '../controllers/property_controller.dart';
import 'property_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<PropertyController>();
    final auth = Get.find<AuthController>();
    final storage = Get.find<StorageService>();

    return Obx(() => Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.navy,
        foregroundColor: Colors.white,
        title: Text('app_title'.tr, style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: auth.toggleLanguage,
            child: Text(auth.lang.value == 'ar' ? 'EN' : 'AR', style: const TextStyle(color: AppTheme.amber, fontWeight: FontWeight.bold)),
          ),
          IconButton(
            onPressed: auth.toggleTheme,
            icon: Icon(auth.isDark.value ? Icons.light_mode : Icons.dark_mode, color: Colors.white),
          ),
        ],
      ),
      floatingActionButton: ctrl.currentTab.value == 0
          ? FloatingActionButton(
              backgroundColor: AppTheme.amber,
              foregroundColor: AppTheme.navy,
              onPressed: () => _showAddDialog(ctrl),
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: ctrl.currentTab.value,
        onTap: (i) => ctrl.currentTab.value = i,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.amber,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home_rounded), label: 'nav_home'.tr),
          BottomNavigationBarItem(icon: const Icon(Icons.favorite_rounded), label: 'nav_favs'.tr),
          BottomNavigationBarItem(icon: const Icon(Icons.calendar_month_rounded), label: 'nav_bookings'.tr),
          BottomNavigationBarItem(icon: const Icon(Icons.person_rounded), label: 'nav_account'.tr),
        ],
      ),
      body: switch (ctrl.currentTab.value) {
        0 => _buildExplore(ctrl, auth.lang.value),
        1 => _buildList(ctrl.favoritesList, ctrl, auth.lang.value, 'no_favs'.tr),
        2 => _buildList(ctrl.bookingsList, ctrl, auth.lang.value, 'no_bookings'.tr),
        _ => _buildAccount(auth, storage),
      },
    ));
  }

  Widget _buildExplore(PropertyController ctrl, String lang) {
    final types = [('all', 'all'.tr), ('apartment', 'apartment'.tr), ('villa', 'villa'.tr), ('office', 'office'.tr)];
    return Column(children: [
      Container(
        color: AppTheme.navy,
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
        child: Column(children: [
          TextField(
            onChanged: (v) => ctrl.searchQuery.value = v,
            style: const TextStyle(color: Colors.black87),
            decoration: InputDecoration(
              hintText: 'search_hint'.tr,
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.search, color: AppTheme.navy),
              isDense: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: types.map((t) {
              final sel = ctrl.selectedType.value == t.$1;
              return Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ChoiceChip(
                  label: Text(t.$2),
                  selected: sel,
                  selectedColor: AppTheme.amber,
                  onSelected: (_) => ctrl.selectedType.value = t.$1,
                ),
              );
            }).toList()),
          ),
        ]),
      ),
      Expanded(child: _buildList(ctrl.filtered, ctrl, lang, 'no_results'.tr)),
    ]);
  }

  Widget _buildList(List<PropertyModel> items, PropertyController ctrl, String lang, String emptyText) {
    if (ctrl.isLoading.value && items.isEmpty) return const Center(child: CircularProgressIndicator());
    if (items.isEmpty) return Center(child: Text(emptyText));
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final p = items[i];
        final booked = ctrl.isBooked(p.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => Get.to(() => PropertyDetailsScreen(item: p)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Expanded(child: Text(p.title(lang), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                  IconButton(
                    icon: Icon(ctrl.isFav(p.id) ? Icons.favorite : Icons.favorite_border, color: Colors.redAccent),
                    onPressed: () => ctrl.toggleFavorite(p.id),
                  ),
                ]),
                Text(p.city(lang), style: const TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 10),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(color: AppTheme.amber, borderRadius: BorderRadius.circular(10)),
                    child: Text('${p.price} ${'per_month'.tr}',
                        style: const TextStyle(color: AppTheme.navy, fontWeight: FontWeight.bold, fontSize: 13)),
                  ),
                  if (booked)
                    Chip(label: Text('booked_badge'.tr), backgroundColor: Colors.green.withValues(alpha: 0.2))
                  else
                    Text('${p.rooms} ${'rooms'.tr} • ${p.area} ${'area'.tr}', style: const TextStyle(fontSize: 12)),
                ]),
              ]),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAccount(AuthController auth, StorageService st) {
    return ListView(padding: const EdgeInsets.all(16), children: [
      Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          leading: const CircleAvatar(backgroundColor: AppTheme.navy, child: Icon(Icons.person, color: AppTheme.amber)),
          title: Text(st.userEmail.isEmpty ? 'user@ejary.com' : st.userEmail, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('app_title'.tr),
        ),
      ),
      const SizedBox(height: 12),
      SwitchListTile(
        title: Text('dark_mode'.tr),
        secondary: const Icon(Icons.dark_mode_outlined),
        value: auth.isDark.value,
        onChanged: (_) => auth.toggleTheme(),
      ),
      ListTile(
        leading: const Icon(Icons.language),
        title: Text('language'.tr),
        trailing: Text(auth.lang.value.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.amber)),
        onTap: auth.toggleLanguage,
      ),
      const SizedBox(height: 18),
      FilledButton.icon(
        style: FilledButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
        onPressed: auth.logout,
        icon: const Icon(Icons.logout),
        label: Text('logout'.tr),
      ),
    ]);
  }

  void _showAddDialog(PropertyController ctrl) {
    final t = TextEditingController();
    final c = TextEditingController();
    final p = TextEditingController();
    Get.dialog(AlertDialog(
      title: Text('add_property'.tr),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: t, decoration: InputDecoration(labelText: 'prop_title'.tr)),
        TextField(controller: c, decoration: InputDecoration(labelText: 'city'.tr)),
        TextField(controller: p, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'price'.tr)),
      ]),
      actions: [
        TextButton(onPressed: Get.back, child: Text('cancel'.tr)),
        FilledButton(
          onPressed: () {
            Get.back();
            ctrl.addNew(t.text, c.text, int.tryParse(p.text.trim()) ?? 0, 'apartment');
          },
          child: Text('save'.tr),
        ),
      ],
    ));
  }
}
