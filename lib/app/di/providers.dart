import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../../core/constants/routes.dart';
import '../../features/products/data/datasources/product_remote_datasource.dart';
import '../../features/products/data/datasources/product_image_upload_datasource.dart';
import '../../features/products/data/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/add_product.dart';
import '../../features/products/presentation/controller/product_controller.dart';

final navigationProvider = StateNotifierProvider<NavigationNotifier, String>((ref) {
  return NavigationNotifier();
});

class NavigationNotifier extends StateNotifier<String> {
  NavigationNotifier() : super(Routes.dashboard);

  void navigateTo(String route) {
    state = route;
  }
}

// HTTP client
final httpClientProvider = Provider<http.Client>((ref) {
  return http.Client();
});

// Product providers
final productRemoteDataSourceProvider = Provider<ProductRemoteDataSource>((ref) {
  return ProductRemoteDataSourceImpl(ref.read(httpClientProvider));
});

final productImageUploadProvider = Provider<ProductImageUploadDataSource>((ref) {
  return ProductImageUploadDataSourceImpl(ref.read(httpClientProvider));
});

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.read(productRemoteDataSourceProvider));
});

final addProductUseCaseProvider = Provider((ref) {
  return AddProduct(ref.read(productRepositoryProvider));
});

final productControllerProvider = StateNotifierProvider<ProductController, ProductState>((ref) {
  return ProductController(ref.read(addProductUseCaseProvider));
});