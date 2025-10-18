import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:pegawai_sekolah_flutter/model/model_pegawai.dart';

class ApiService {
  static const baseUrl = "http://192.168.1.10:8085/pegawai_sekolah_api";

  // LOGIN
  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"username": username, "password": password}),
    );
    return jsonDecode(response.body);
  }

  // REGISTER
  static Future<Map<String, dynamic>> register(
    String fullname,
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "fullname": fullname,
        "username": username,
        "password": password,
      }),
    );
    return jsonDecode(response.body);
  }

  // GET PEGAWAI
  static Future<ModelPegawai> getPegawai() async {
    final response = await http.get(Uri.parse("$baseUrl/getPegawai.php"));
    return ModelPegawai.fromJson(jsonDecode(response.body));
  }

  // ADD PEGAWAI (sesuai model: name, position, phone, email, address)
  static Future<Map<String, dynamic>> addPegawai(
    String name,
    String position,
    String phone,
    String email,
    String address,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/addPegawai.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "position": position,
        "phone": phone,
        "email": email,
        "address": address,
      }),
    );
    return jsonDecode(response.body);
  }

  // EDIT PEGAWAI
  static Future<Map<String, dynamic>> editPegawai(
    String id,
    String name,
    String position,
    String phone,
    String email,
    String address,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/editPegawai.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "id": id,
        "name": name,
        "position": position,
        "phone": phone,
        "email": email,
        "address": address,
      }),
    );
    return jsonDecode(response.body);
  }

  // DELETE PEGAWAI
  static Future<Map<String, dynamic>> deletePegawai(String id) async {
    final response = await http.post(
      Uri.parse("$baseUrl/deletePegawai.php"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"id": id}),
    );
    return jsonDecode(response.body);
  }
}
