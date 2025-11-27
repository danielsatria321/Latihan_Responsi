import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo.dart';

class AmiiboService {
  static const String baseUrl = 'https://www.amiiboapi.com/api/amiibo';

  Future<List<Amiibo>> fetchAmiibos() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> amiiboList = data['amiibo'] ?? [];

        return amiiboList.map((json) => Amiibo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load amiibos');
      }
    } catch (e) {
      throw Exception('Error fetching amiibos: $e');
    }
  }
}
