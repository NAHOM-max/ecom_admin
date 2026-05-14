import '../entities/product.dart';

abstract class ProductRepository {
  Future<Product> addProduct(Product product);
}