import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/menu_item.dart';
import 'excel_providers.dart';

// Menu items data - now uses Excel
final menuItemsProvider = Provider<List<MenuItem>>((ref) {
  final asyncItems = ref.watch(excelMenuItemsProvider);
  return asyncItems.when(
    data: (items) => items,
    loading: () => [],
    error: (_, __) => [],
  );
});

// Search query provider
final searchQueryProvider = StateProvider<String>((ref) => '');

// Selected category provider
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');

// Filtered menu items provider
final filteredMenuItemsProvider = Provider<List<MenuItem>>((ref) {
  final menuItems = ref.watch(menuItemsProvider);
  final searchQuery = ref.watch(searchQueryProvider);
  final selectedCategory = ref.watch(selectedCategoryProvider);

  return menuItems.where((item) {
    final matchesCategory =
        selectedCategory == 'All' || item.category == selectedCategory;
    final matchesSearch =
        item.name.toLowerCase().contains(searchQuery.toLowerCase());
    return matchesCategory && matchesSearch;
  }).toList();
});
