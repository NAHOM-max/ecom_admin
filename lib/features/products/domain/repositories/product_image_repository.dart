import 'dart:typed_data';

abstract class ProductImageRepository {
  Future<String> uploadImage(Uint8List imageBytes, String fileName);
}