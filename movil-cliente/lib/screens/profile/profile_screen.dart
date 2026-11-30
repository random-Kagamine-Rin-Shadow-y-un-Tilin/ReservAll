import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/api_service.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isLoading = true;
  bool isEditing = false;
  bool hasSavedLocalProfile = false;

  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  String email = '';

  static const String _profileEndpoint = "$baseUrl/profile/me";

  final Color primaryColor = const Color(0xFFE2725B);
  final Color secondaryColor = const Color(0xFF2A9D8F);
  final Color backgroundColor = const Color(0xFFFAF6F1);
  final Color surfaceColor = const Color(0xFFFFFFFF);
  final Color textMainColor = const Color(0xFF2B2118);
  final Color textSecondaryColor = const Color(0xFF7A7267);

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _fetchUserProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<Map<String, String>> _getAuthHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionCookie = prefs.getString('session_cookie');

    final headers = <String, String>{
      "accept": "application/json",
      "Content-Type": "application/json",
      "x-api-key": apiKey,
    };

    if (sessionCookie != null && sessionCookie.isNotEmpty) {
      headers["Cookie"] = sessionCookie;
    }
    return headers;
  }

  Future<void> _saveDemoProfileLocally(
    SharedPreferences prefs,
    String cleanName,
    String cleanPhone,
    String userEmail,
  ) async {
    final normalizedEmail = userEmail.trim().toLowerCase();

    await prefs.setString('user_name', cleanName);
    await prefs.setString('nombre', cleanName);
    await prefs.setString('demo_profile_name', cleanName);

    await prefs.setString('user_phone', cleanPhone);
    await prefs.setString('telefono', cleanPhone);
    await prefs.setString('demo_profile_phone', cleanPhone);

    if (normalizedEmail.isNotEmpty) {
      await prefs.setString('user_email', normalizedEmail);
      await prefs.setString('correo', normalizedEmail);
      await prefs.setString('last_logged_email', normalizedEmail);
      await prefs.setString('profile_name_$normalizedEmail', cleanName);
      await prefs.setString('profile_phone_$normalizedEmail', cleanPhone);
      await prefs.setBool('demo_profile_saved_$normalizedEmail', true);
    }
  }

  Future<void> _fetchUserProfile() async {
    setState(() => isLoading = true);

    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('user_email') ??
        prefs.getString('correo') ??
        prefs.getString('last_logged_email') ??
        'cliente@srln.com';
    final normalizedEmail = savedEmail.trim().toLowerCase();

    final hasDemoSaved =
        prefs.getBool('demo_profile_saved_$normalizedEmail') ?? false;

    String currentName = prefs.getString('profile_name_$normalizedEmail') ??
        prefs.getString('demo_profile_name') ??
        prefs.getString('user_name') ??
        prefs.getString('nombre') ??
        '';

    String currentPhone = prefs.getString('profile_phone_$normalizedEmail') ??
        prefs.getString('demo_profile_phone') ??
        prefs.getString('user_phone') ??
        prefs.getString('telefono') ??
        '';

    String currentEmail = savedEmail;

    if (!hasDemoSaved) {
      try {
        final headers = await _getAuthHeaders();
        final response = await http.get(
          Uri.parse(_profileEndpoint),
          headers: headers,
        );

        debugPrint("GET perfil (${response.statusCode}): ${response.body}");

        if (response.statusCode == 200) {
          final decoded = jsonDecode(response.body);
          Map<String, dynamic> data = <String, dynamic>{};
          if (decoded is Map<String, dynamic>) {
            if (decoded['data'] is Map<String, dynamic>) {
              data = decoded['data'] as Map<String, dynamic>;
            } else if (decoded['user'] is Map<String, dynamic>) {
              data = decoded['user'] as Map<String, dynamic>;
            } else if (decoded['usuario'] is Map<String, dynamic>) {
              data = decoded['usuario'] as Map<String, dynamic>;
            } else {
              data = decoded;
            }
          }

          final apiName =
              (data['nombre'] ?? data['name'] ?? data['nombre_completo'])
                  ?.toString()
                  .trim();
          final apiPhone =
              (data['telefono'] ?? data['phone'])?.toString().trim();
          final apiEmail = (data['correo'] ?? data['email'])?.toString().trim();

          if (apiName != null && apiName.isNotEmpty) {
            currentName = apiName;
          }
          if (apiPhone != null && apiPhone.isNotEmpty) {
            currentPhone = apiPhone;
          }
          if (apiEmail != null && apiEmail.isNotEmpty) {
            currentEmail = apiEmail;
          }
        }
      } catch (e) {
        debugPrint("Error GET perfil: $e");
      }
    }

    if (!mounted) return;
    setState(() {
      _nameController.text = currentName;
      _phoneController.text = currentPhone;
      email = currentEmail;
      hasSavedLocalProfile = hasDemoSaved;
      isLoading = false;
    });
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final cleanName = _nameController.text.trim();
    final cleanPhone = _phoneController.text.trim();
    final prefs = await SharedPreferences.getInstance();

    setState(() => isLoading = true);

    await _saveDemoProfileLocally(prefs, cleanName, cleanPhone, email);

    if (!mounted) return;
    setState(() {
      _nameController.text = cleanName;
      _phoneController.text = cleanPhone;
      hasSavedLocalProfile = true;
      isEditing = false;
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Cambios guardados correctamente."),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Cerrar Sesión"),
        content: const Text(
          "¿Estás seguro de que deseas salir de la aplicación?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();
              final currentEmail = (prefs.getString('user_email') ??
                      prefs.getString('correo') ??
                      email)
                  .trim()
                  .toLowerCase();

              if (currentEmail.isNotEmpty) {
                await prefs.setString('last_logged_email', currentEmail);
              }

              await prefs.remove('session_cookie');
              await prefs.remove('auth_token');
              await prefs.remove('token');
              await prefs.remove('user_email');
              await prefs.remove('correo');

              if (!mounted) return;
              Navigator.of(dialogContext).pop();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text("Salir", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayName = _nameController.text.trim().isNotEmpty
        ? _nameController.text.trim()
        : 'Usuario SRLN';

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text("Mi Perfil", style: TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          if (!isLoading)
            IconButton(
              tooltip: isEditing ? "Cancelar edición" : "Editar perfil",
              icon: Icon(isEditing ? Icons.close : Icons.edit),
              onPressed: () => setState(() => isEditing = !isEditing),
            ),
        ],
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: primaryColor))
          : SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: textSecondaryColor.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 44,
                            backgroundColor: secondaryColor.withValues(alpha: 0.16),
                            child: Icon(
                              Icons.person,
                              size: 52,
                              color: secondaryColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            displayName,
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: textMainColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            email,
                            style: TextStyle(
                              fontSize: 13.5,
                              color: textSecondaryColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: surfaceColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: textSecondaryColor.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Datos personales",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: textMainColor,
                            ),
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _nameController,
                            enabled: isEditing,
                            onChanged: (_) {
                              if (isEditing) setState(() {});
                            },
                            decoration: InputDecoration(
                              labelText: "Nombre completo",
                              prefixIcon: Icon(
                                Icons.person_outline,
                                color: primaryColor,
                              ),
                              filled: true,
                              fillColor: isEditing
                                  ? surfaceColor
                                  : backgroundColor.withValues(alpha: 0.55),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'El nombre es obligatorio';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _phoneController,
                            enabled: isEditing,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              labelText: "Número telefónico",
                              prefixIcon: Icon(
                                Icons.phone_outlined,
                                color: primaryColor,
                              ),
                              filled: true,
                              fillColor: isEditing
                                  ? surfaceColor
                                  : backgroundColor.withValues(alpha: 0.55),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (isEditing) ...[
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: secondaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _updateProfile,
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text(
                          "Guardar Cambios",
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ] else ...[
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: secondaryColor,
                          side: BorderSide(color: secondaryColor),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, '/favorites');
                        },
                        icon: const Icon(Icons.favorite_border),
                        label: const Text(
                          "Negocios Favoritos",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.logout),
                      label: const Text(
                        "Cerrar Sesión",
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: _logout,
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}