import 'datasources/product_remote_datasource.dart';
import 'models/product_model.dart';
import '../domain/entities/product.dart';
import '../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<Product> addProduct(Product product) async {
    final productModel = ProductModel.fromEntity(product);
    final createdProduct = await remoteDataSource.addProduct(productModel);
    return createdProduct;
  }
}