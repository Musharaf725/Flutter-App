import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/picsum_image.dart';

class PicsumRepository {
  final String _base = 'https://picsum.photos';

  Future<List<PicsumImage>> fetchImages({int limit = 10}) async {
    final url = Uri.parse('$_base/v2/list?limit=$limit');
    final resp = await http.get(url);
    if (resp.statusCode == 200) {
      final List jsonList = json.decode(resp.body);
      return jsonList.map((e) => PicsumImage.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load images');
    }
  }
}
