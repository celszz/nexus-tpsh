import 'package:http/http.dart' as http;
import 'dart:async';

Future<Map<String, bool>> checkHealth() async {
  String pbKey = String.fromEnvironment("DB_PUBLISHABLE_KEY");
  String baseUrl = String.fromEnvironment('DB_URL');
  Duration timeout = const Duration(seconds: 5);
  final headers = {
    "apikey": pbKey,
    "Authorization": "Bearer $pbKey",
  };
  final endpoints = {
    "auth": "$baseUrl/auth/v1/health",
    "database": "$baseUrl/rest/v1/",
    "storage": "$baseUrl/storage/v1/status",
  };
  Map<String, bool> results = <String, bool>{};


  await Future.wait(endpoints.entries.map((entry) async {
    // try {
    //   final response = await http.get(Uri.parse(entry.value), headers: headers).timeout(timeout);
    //   results[entry.key] = response.statusCode >= 200 && response.statusCode < 300;
    // } on TimeoutException {
    //   results[entry.key] = false;
    // } catch (_){
    //   results[entry.key] = false;
    // }
    try {
      final response = await http
          .get(Uri.parse(entry.value), headers: headers)
          .timeout(timeout);

      print('[${entry.key}] Status: ${response.statusCode}');
      print('[${entry.key}] Body: ${response.body}');

      results[entry.key] =
          response.statusCode >= 200 && response.statusCode < 300;
    } on TimeoutException {
      print('[${entry.key}] TIMEOUT');
      results[entry.key] = false;
    } catch (e) {
      print('[${entry.key}] ERROR: $e');
      results[entry.key] = false;
    }
  }));

  print(results);
  return results;
}
