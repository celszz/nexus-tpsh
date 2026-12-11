import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

Future<Map<String, bool>> checkHealth() async {
  String pbKey = dotenv.get("DB_PUBLISHABLE_KEY");
  String baseUrl = dotenv.get('DB_URL');
  Duration timeout = const Duration(seconds: 10);
  final headers = {
    "apikey": pbKey,
    "Authorization": "Bearer $pbKey",
  };
  final endpoints = {
    "auth": "$baseUrl/auth/v1/health",
    "database": "$baseUrl/rest/v1/users?select=id&limit=1",
    "storage": "$baseUrl/storage/v1/status",
  };
  Map<String, bool> results = <String, bool>{};

  await Future.wait(endpoints.entries.map((entry) async {
    try {
      final response = await http.get(Uri.parse(entry.value), headers: headers).timeout(timeout);
      results[entry.key] = response.statusCode >= 200 && response.statusCode < 300;
    } on TimeoutException {
      results[entry.key] = false;
    } catch (_){
      results[entry.key] = false;
    }
  }));
  try {
    final funcResponse = await Supabase.instance.client.functions.invoke("ef-health-check");
    results["functions"] = funcResponse.data["success"];
  } catch (_){
    results["functions"] = false;
  }


  if (kDebugMode) {
    print(results);
  }
  return results;
}
