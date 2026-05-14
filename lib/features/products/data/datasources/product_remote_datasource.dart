import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/product_model.dart';
import '../../../../core/constants/api_constants.dart';

abstract class ProductRemoteDataSource {
  Future<ProductModel> addProduct(ProductModel product);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client _client;

  ProductRemoteDataSourceImpl(this._client);

  @override
  Future<ProductModel> addProduct(ProductModel product) async {
    try {
      final response = await _client.post(
        Uri.parse('${ApiConstants.baseUrl}/add_products'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(product.toJson()),
      ).timeout(ApiConstants.connectTimeout);
      if (response.statusCode == 201) {
        return ProductModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}