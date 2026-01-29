import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/menu_item.dart';
import '../models/order.dart';
import '../services/excel_service.dart';

// Menu Items Provider
final excelMenuItemsProvider = FutureProvider<List<MenuItem>>((ref) async {
  return await ExcelService.readMenuItems();
});

final menuItemsNotifierProvider =
    StateNotifierProvider<MenuItemsNotifier, AsyncValue<List<MenuItem>>>((ref) {
  return MenuItemsNotifier(ref);
});

class MenuItemsNotifier extends StateNotifier<AsyncValue<List<MenuItem>>> {
  final Ref ref;

  MenuItemsNotifier(this.ref) : super(const AsyncValue.loading()) {
    loadMenuItems();
  }

  Future<void> loadMenuItems() async {
    state = const AsyncValue.loading();
    try {
      final items = await ExcelService.readMenuItems();
      state = AsyncValue.data(items);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> saveMenuItems(List<MenuItem> items) async {
    await ExcelService.writeMenuItems(items);
    await loadMenuItems();
  }

  Future<void> addMenuItem(MenuItem item) async {
    final currentItems = state.value ?? [];
    final updatedItems = [...currentItems, item];
    await saveMenuItems(updatedItems);
  }

  Future<void> updateMenuItem(MenuItem item) async {
    final currentItems = state.value ?? [];
    final updatedItems =
        currentItems.map((i) => i.id == item.id ? item : i).toList();
    await saveMenuItems(updatedItems);
  }

  Future<void> deleteMenuItem(int id) async {
    final currentItems = state.value ?? [];
    final updatedItems = currentItems.where((i) => i.id != id).toList();
    await saveMenuItems(updatedItems);
  }
}

// Orders Provider
final excelOrdersProvider = FutureProvider<List<Order>>((ref) async {
  return await ExcelService.readOrders();
});

final ordersNotifierProvider =
    StateNotifierProvider<OrdersNotifier, AsyncValue<List<Order>>>((ref) {
  return OrdersNotifier(ref);
});

class OrdersNotifier extends StateNotifier<AsyncValue<List<Order>>> {
  final Ref ref;

  OrdersNotifier(this.ref) : super(const AsyncValue.loading()) {
    loadOrders();
  }

  Future<void> loadOrders() async {
    state = const AsyncValue.loading();
    try {
      final orders = await ExcelService.readOrders();
      state = AsyncValue.data(orders);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> saveOrder(Order order) async {
    await ExcelService.writeOrder(order);
    await loadOrders();
  }
}

// Settings Provider
final excelSettingsProvider = FutureProvider<Map<String, String>>((ref) async {
  return await ExcelService.readSettings();
});

final settingsNotifierProvider =
    StateNotifierProvider<SettingsNotifier, AsyncValue<Map<String, String>>>(
        (ref) {
  return SettingsNotifier(ref);
});

class SettingsNotifier extends StateNotifier<AsyncValue<Map<String, String>>> {
  final Ref ref;

  SettingsNotifier(this.ref) : super(const AsyncValue.loading()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    state = const AsyncValue.loading();
    try {
      final settings = await ExcelService.readSettings();
      state = AsyncValue.data(settings);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> saveSettings(Map<String, String> settings) async {
    await ExcelService.writeSettings(settings);
    await loadSettings();
  }

  Future<void> updateSetting(String key, String value) async {
    final currentSettings = state.value ?? {};
    final updatedSettings = {...currentSettings, key: value};
    await saveSettings(updatedSettings);
  }
}
