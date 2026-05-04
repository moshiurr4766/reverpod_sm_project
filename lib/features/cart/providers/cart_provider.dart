import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_sm_project/features/cart/models/cart_item_model.dart';
import 'package:riverpod_sm_project/features/products/models/product_model.dart';

class CartNotifier extends StateNotifier<List<CartItemModel>> {
  CartNotifier() : super([]);

  void addProduct(ProductModel product) {
    final existingIndex = state.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      final updated = state[existingIndex].copyWith(quantity: state[existingIndex].quantity + 1);
      state = [...state]..[existingIndex] = updated;
    } else {
      state = [...state, CartItemModel(product: product, quantity: 1)];
    }
  }

  void removeProduct(String productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  void clearCart() {
    state = [];
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItemModel>>((ref) {
  return CartNotifier();
});
