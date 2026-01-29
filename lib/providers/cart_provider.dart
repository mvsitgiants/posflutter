import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/order.dart';
import '../services/excel_service.dart';

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addItem(MenuItem menuItem) {
    final existingIndex = state.indexWhere(
      (item) => item.menuItem.id == menuItem.id,
    );

    if (existingIndex >= 0) {
      // Item already in cart, increase quantity
      final updatedCart = List<CartItem>.from(state);
      updatedCart[existingIndex] = CartItem(
        menuItem: menuItem,
        quantity: updatedCart[existingIndex].quantity + 1,
      );
      state = updatedCart;
    } else {
      // New item, add to cart
      state = [...state, CartItem(menuItem: menuItem, quantity: 1)];
    }
  }

  void removeItem(int menuItemId) {
    state = state.where((item) => item.menuItem.id != menuItemId).toList();
  }

  void updateQuantity(int menuItemId, int quantity) {
    if (quantity <= 0) {
      removeItem(menuItemId);
      return;
    }

    final updatedCart = state.map((item) {
      if (item.menuItem.id == menuItemId) {
        return CartItem(menuItem: item.menuItem, quantity: quantity);
      }
      return item;
    }).toList();

    state = updatedCart;
  }

  void incrementQuantity(int menuItemId) {
    final item = state.firstWhere(
      (item) => item.menuItem.id == menuItemId,
      orElse: () => throw Exception('Item not found'),
    );
    updateQuantity(menuItemId, item.quantity + 1);
  }

  void decrementQuantity(int menuItemId) {
    final item = state.firstWhere(
      (item) => item.menuItem.id == menuItemId,
      orElse: () => throw Exception('Item not found'),
    );
    updateQuantity(menuItemId, item.quantity - 1);
  }

  Future<void> clearCart({String? tableNumber}) async {
    if (state.isNotEmpty && tableNumber != null) {
      // Save order to Excel before clearing
      final order = Order(
        id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
        dateTime: DateTime.now(),
        tableNumber: tableNumber,
        items: List.from(state),
        subtotal: getSubtotal(),
        tax: getTax(0.10),
        total: getTotal(0.10),
        status: 'Completed',
      );
      await ExcelService.writeOrder(order);
    }
    state = [];
  }

  double getSubtotal() {
    return state.fold<double>(
      0.0,
      (sum, item) => sum + item.totalPrice,
    );
  }

  double getTax(double taxRate) {
    return getSubtotal() * taxRate;
  }

  double getTotal(double taxRate) {
    return getSubtotal() + getTax(taxRate);
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>(
  (ref) => CartNotifier(),
);

// Tax rate provider (default 10%)
final taxRateProvider = StateProvider<double>((ref) => 0.10);

// Cart calculations providers
final cartSubtotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold<double>(
    0.0,
    (sum, item) => sum + item.totalPrice,
  );
});

final cartTaxProvider = Provider<double>((ref) {
  final subtotal = ref.watch(cartSubtotalProvider);
  final taxRate = ref.watch(taxRateProvider);
  return subtotal * taxRate;
});

final cartTotalProvider = Provider<double>((ref) {
  final subtotal = ref.watch(cartSubtotalProvider);
  final tax = ref.watch(cartTaxProvider);
  return subtotal + tax;
});
