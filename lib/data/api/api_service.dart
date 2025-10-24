import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ⚠️ IMPORTANTE:
  // - Si usas Flutter Web → usa tu IP local (ej. 192.168.x.x)
  // - Si usas emulador Android → usa 10.0.2.2
  static const String baseUrl = "http://10.164.214.231:5000/api";

  // 🧱 Registro de usuario
  static Future<Map<String, dynamic>> registerUser({
    required String nombre,
    required String correo,
    required String contrasena,
    required String tipoUsuario,
    String? telefono, // opcional por ahora
  }) async {
    final url = Uri.parse('$baseUrl/auth/register');

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "nombre": nombre,
          "correo": correo,
          "contrasena": contrasena,
          "tipo_usuario": tipoUsuario,
          "telefono": telefono ?? "", // nuevo campo opcional
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        // Maneja errores de servidor
        return {
          "error": "Error ${response.statusCode}: ${response.reasonPhrase}",
          "body": response.body
        };
      }
    } catch (e) {
      // Errores de conexión
      return {"error": "Error de conexión: $e"};
    }
  }

  // 🔐 Login
  static Future<Map<String, dynamic>> loginUser({
    required String correo,
    required String contrasena,
  }) async {
    final url = Uri.parse('$baseUrl/auth/login');

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "correo": correo,
          "contrasena": contrasena,
        }),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        return {
          "error": "Error ${response.statusCode}: ${response.reasonPhrase}",
          "body": response.body
        };
      }
    } catch (e) {
      return {"error": "Error de conexión: $e"};
    }
  }
}
