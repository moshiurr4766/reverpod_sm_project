import 'package:riverpod_sm_project/features/products/data/product_api.dart';
import 'package:riverpod_sm_project/features/products/models/product_model.dart';

class ProductRepository {
  final ProductApi _api;

  ProductRepository(this._api);

  Future<List<ProductModel>> fetchProducts() {
    return _api.fetchProducts();
  }
}
