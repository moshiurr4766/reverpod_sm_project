import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_sm_project/features/products/data/product_api.dart';
import 'package:riverpod_sm_project/features/products/data/product_repository.dart';
import 'package:riverpod_sm_project/features/products/models/product_model.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository(ProductApi());
});

final productListProvider = FutureProvider<List<ProductModel>>((ref) {
  return ref.watch(productRepositoryProvider).fetchProducts();
});

final selectedProductProvider = StateProvider<ProductModel?>((ref) => null);
