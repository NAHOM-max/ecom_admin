import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/add_product.dart';

class ProductState {
  final bool isLoading;
  final String? error;
  final bool isSuccess;
  final Product? createdProduct;

  const ProductState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
    this.createdProduct,
  });

  ProductState copyWith({
    bool? isLoading,
    String? error,
    bool? isSuccess,
    Product? createdProduct,
  }) {
    return ProductState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isSuccess: isSuccess ?? this.isSuccess,
      createdProduct: createdProduct ?? this.createdProduct,
    );
  }
}

class ProductController extends StateNotifier<ProductState> {
  final AddProduct _addProduct;

  ProductController(this._addProduct) : super(const ProductState());

  Future<void> addProduct({
    required String name,
    required double price,
    required String category,
    required String group,
    String? imagePath,
  }) async {
    state = state.copyWith(isLoading: true, error: null, isSuccess: false);

    try {
      final product = Product(
        name: name,
        price: price,
        category: category,
        group: group,
        imagePath: imagePath,
      );

      final createdProduct = await _addProduct(product);
      state = state.copyWith(
        isLoading: false, 
        isSuccess: true, 
        createdProduct: createdProduct,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void resetState() {
    state = const ProductState();
  }
}