import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '/services/api_service.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;

  final Color primaryColor = const Color(0xFFE2725B);
  final Color secondaryColor = const Color(0xFF2A9D8F);
  final Color backgroundColor = const Color(0xFFFAF6F1);
  final Color surfaceColor = const Color(0xFFFFFFFF);
  final Color textMainColor = const Color(0xFF2B2118);
  final Color textSecondaryColor = const Color(0xFF7A7267);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String value) {
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return emailRegex.hasMatch(value.trim());
  }

  void _classifyServerError(int statusCode, String rawDetail) {
    final detail = rawDetail.trim();
    final lower = detail.toLowerCase();

    final mentionsPassword = lower.contains('password') ||
        lower.contains('contraseña') ||
        lower.contains('contrasena') ||
        lower.contains('clave');

    final mentionsEmailOrUser = lower.contains('correo') ||
        lower.contains('email') ||
        lower.contains('usuario') ||
        lower.contains('user') ||
        lower.contains('not found') ||
        lower.contains('no existe') ||
        lower.contains('registrad');

    setState(() {
      _emailError = null;
      _passwordError = null;

      if (mentionsPassword && !mentionsEmailOrUser) {
        _passwordError = detail.isNotEmpty
            ? detail
            : "Contraseña incorrecta. Verifica e inténtalo de nuevo.";
      } else if (mentionsEmailOrUser && !mentionsPassword) {
        _emailError = detail.isNotEmpty
            ? detail
            : "Correo incorrecto o no registrado.";
      } else if (statusCode == 404) {
        _emailError = "Correo incorrecto o no registrado.";
      } else {
     
        final genericMsg = detail.isNotEmpty
            ? detail
            : "Verifica tu correo o contraseña.";
        _emailError = genericMsg;
        _passwordError = genericMsg;
      }
    });
  }

  Future<void> _login() async {
    setState(() {
      _emailError = null;
      _passwordError = null;
    });

    final String cleanEmail = emailController.text.trim();
    final String cleanPassword = passwordController.text.trim();

    if (cleanEmail.isEmpty) {
      setState(() => _emailError = 'Ingresa tu correo electrónico');
      return;
    }
    if (!_isValidEmail(cleanEmail)) {
      setState(() {
        _emailError = 'Correo incorrecto. Ingresa un formato válido.';
      });
      return;
    }
    if (cleanPassword.isEmpty) {
      setState(() => _passwordError = 'Ingresa tu contraseña');
      return;
    }

    setState(() => isLoading = true);

    final String normalizedEmail = cleanEmail.toLowerCase();
    final Map<String, dynamic> bodyData = {
      "correo": cleanEmail,
      "password": cleanPassword,
    };

    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/login"),
        headers: {
          "accept": "application/json",
          "Content-Type": "application/json",
          "x-api-key": apiKey,
        },
        body: jsonEncode(bodyData),
      );

      if (!mounted) return;
      setState(() => isLoading = false);

      if (response.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_email', cleanEmail);
        await prefs.setString('correo', cleanEmail);
        await prefs.setString('last_logged_email', normalizedEmail);

        String? rawCookie = response.headers['set-cookie'];
        if (rawCookie != null) {
          await prefs.setString('session_cookie', rawCookie);
        }

        try {
          final decoded = jsonDecode(response.body);
          if (decoded is Map<String, dynamic>) {
            final userMap = (decoded['user'] is Map<String, dynamic>)
                ? decoded['user'] as Map<String, dynamic>
                : (decoded['usuario'] is Map<String, dynamic>)
                    ? decoded['usuario'] as Map<String, dynamic>
                    : decoded;

            final apiName =
                (userMap['nombre'] ?? userMap['name'])?.toString().trim();
            if (apiName != null && apiName.isNotEmpty) {
              await prefs.setString('user_name', apiName);
              await prefs.setString('nombre', apiName);
              await prefs.setString('profile_name_$normalizedEmail', apiName);
            }

            final apiPhone =
                (userMap['telefono'] ?? userMap['phone'])?.toString().trim();
            if (apiPhone != null && apiPhone.isNotEmpty) {
              await prefs.setString('user_phone', apiPhone);
              await prefs.setString('telefono', apiPhone);
              await prefs.setString('profile_phone_$normalizedEmail', apiPhone);
            }
          }
        } catch (_) {}

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("¡Bienvenido! Has iniciado sesión correctamente."),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.pushReplacementNamed(context, '/home');
      } else {
        String errorMsg = "";
        try {
          final errorBody = jsonDecode(response.body);
          if (errorBody is Map<String, dynamic>) {
            errorMsg = (errorBody['detail'] ??
                    errorBody['message'] ??
                    errorBody['error'] ??
                    '')
                .toString();
          }
        } catch (_) {}

        _classifyServerError(response.statusCode, errorMsg);

        if (!mounted) return;
        final snackText = _emailError ??
            _passwordError ??
            "Verifica tu correo o contraseña.";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(snackText),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      debugPrint("Error de conexión en login: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error de conexión con el servidor."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  OutlineInputBorder _fieldBorder({Color? color, double width = 1.2}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: color == null
          ? BorderSide.none
          : BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool hasPasswordError = _passwordError != null;
    final bool hasEmailError = _emailError != null;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Iniciar Sesión",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: textMainColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Ingresa tus datos para gestionar tus citas en ReservAll.",
                  style: TextStyle(fontSize: 14, color: textSecondaryColor),
                ),
                const SizedBox(height: 30),

                Text(
                  "Correo electrónico",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: hasEmailError ? Colors.red.shade700 : textMainColor,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: (_) {
                    if (_emailError != null || _passwordError != null) {
                      setState(() {
                        _emailError = null;
                        if (_passwordError == "Verifica tu correo o contraseña.") {
                          _passwordError = null;
                        }
                      });
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "correo@ejemplo.com",
                    errorText: _emailError,
                    errorMaxLines: 2,
                    filled: true,
                    fillColor: hasEmailError
                        ? Colors.red.withValues(alpha: 0.05)
                        : surfaceColor,
                    border: _fieldBorder(),
                    enabledBorder: _fieldBorder(),
                    focusedBorder: _fieldBorder(
                      color: secondaryColor,
                      width: 1.5,
                    ),
                    errorBorder: _fieldBorder(color: Colors.red, width: 1.8),
                    focusedErrorBorder: _fieldBorder(
                      color: Colors.red,
                      width: 2.0,
                    ),
                    prefixIcon: Icon(
                      Icons.email,
                      color: hasEmailError ? Colors.red : textSecondaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  "Contraseña",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: hasPasswordError
                        ? Colors.red.shade700
                        : textMainColor,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: passwordController,
                  obscureText: _obscurePassword,
                  onChanged: (_) {
                    if (_passwordError != null) {
                      setState(() => _passwordError = null);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "********",
                    errorText: _passwordError,
                    errorMaxLines: 2,
                    filled: true,
                    fillColor: hasPasswordError
                        ? Colors.red.withValues(alpha: 0.05)
                        : surfaceColor,
                    border: _fieldBorder(),
                    enabledBorder: _fieldBorder(),
                    focusedBorder: _fieldBorder(
                      color: secondaryColor,
                      width: 1.5,
                    ),
                    errorBorder: _fieldBorder(color: Colors.red, width: 1.8),
                    focusedErrorBorder: _fieldBorder(
                      color: Colors.red,
                      width: 2.0,
                    ),
                    prefixIcon: Icon(
                      Icons.lock,
                      color: hasPasswordError ? Colors.red : textSecondaryColor,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: hasPasswordError
                            ? Colors.red
                            : textSecondaryColor,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                ),
                const SizedBox(height: 35),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: isLoading ? null : _login,
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "Entrar",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "¿No estás registrado?",
                      style: TextStyle(color: textSecondaryColor),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const RegisterScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Regístrate aquí",
                        style: TextStyle(
                          color: secondaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}