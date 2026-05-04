import 'package:riverpod_sm_project/core/network/network_client.dart';
import 'package:riverpod_sm_project/features/products/models/product_model.dart';

class ProductApi {
  final NetworkClient _client;

  ProductApi([NetworkClient? client])
    : _client = client ?? const NetworkClient();

  Future<List<ProductModel>> fetchProducts() {
    return _client.fetch(() async {
      return const [
        ProductModel(
          id: 'p1',
          title: 'Riverpod Hoodie',
          description: 'Comfortable hoodie built for state management days.',
          price: 49.99,
          imageUrl: 'https://via.placeholder.com/150',
        ),
        ProductModel(
          id: 'p2',
          title: 'Flutter Sneakers',
          description: 'Lightweight footwear for your Flutter journey.',
          price: 79.99,
          imageUrl: 'https://via.placeholder.com/150',
        ),
        ProductModel(
          id: 'p3',
          title: 'Dev Notebook',
          description: 'Write ideas and architecture notes in one place.',
          price: 14.99,
          imageUrl: 'https://via.placeholder.com/150',
        ),
      ];
    });
  }
}
