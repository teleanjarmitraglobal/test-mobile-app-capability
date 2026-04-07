import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:teleanjar/apps/commons/models/product_model.dart';
import 'package:teleanjar/apps/shared/api/api.dart';
import 'package:teleanjar/apps/shared/utils/log.dart';
import 'package:http/http.dart' as http;

class HomeProvider {
  Map<String, String> contentType({FileClass? file}) => {
    HttpHeaders.acceptHeader: file?.contentType?[0] ?? 'application/json',
    HttpHeaders.contentTypeHeader: file?.contentType?[1] ?? 'image/webp',
  };
  Future<Uint8List?> getImageWithHeader(FileClass file) async {
  final response = await http.get(
    Uri.parse(file.url ?? ''),
    headers: contentType(file: file),
  );

  if (response.statusCode == 200) {
    return response.bodyBytes;
  }

  throw Exception("Image Error");

  }

  Future<ProductModel?> getProduct() async {
    var baseUrl = apiProduct;
    Uri url = Uri.parse(baseUrl);
    logger.t(url);
    final response = await http.get(url);
    var jsonString = response.body;

    logger.w(jsonDecode(jsonString));
    logger.w(response.statusCode);
    if (response.statusCode == 200) {
      return productFromJson(jsonString);
    }
    return null;
  }
}
