import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:typed_data';
import '../../../../core/constants/api_constants.dart';

abstract class ProductImageUploadDataSource {
  Future<String> uploadImage(Uint8List imageBytes, String fileName);
}

class ProductImageUploadDataSourceImpl implements ProductImageUploadDataSource {
  final http.Client _client;

  ProductImageUploadDataSourceImpl(this._client);

  @override
  Future<String> uploadImage(Uint8List imageBytes, String fileName) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}/upload/product-image');
      final request = http.MultipartRequest('POST', uri);
      
      request.files.add(http.MultipartFile.fromBytes(
        'image',
        imageBytes,
        filename: fileName,
      ));
      
      final response = await _client.send(request).timeout(ApiConstants.connectTimeout);
      final responseBody = await response.stream.bytesToString();
      
      if (response.statusCode == 200) {
        final data = json.decode(responseBody);
        return data['imagePath'];
      } else {
        throw Exception('Failed to upload image: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Image upload error: $e');
    }
  }
}