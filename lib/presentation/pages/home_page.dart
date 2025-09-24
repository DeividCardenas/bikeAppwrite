import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:users/controllers/user_controller.dart';
import 'package:users/presentation/pages/bikes_list_page.dart';
import 'package:users/model/user_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _usernameController;
  late final TextEditingController _passwordController;
  late final UserController _userController;
  bool _listenerRegistered = false;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _passwordController = TextEditingController();
    _userController = Get.find<UserController>();

    if (!_listenerRegistered) {
      ever<UserModel?>(
        _userController.currentUser,
            (UserModel? user) {
          if (user != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                Get.off(() => BikesListPage());
              }
            });
          }
        },
      );
      _listenerRegistered = true;
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitLogin() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    final success = await _userController.login(username, password);

    if (success) {
      Get.snackbar(
        '¡Bienvenido!',
        'Inicio de sesión exitoso',
        backgroundColor: const Color(0xff10b981),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );

      _usernameController.clear();
      _passwordController.clear();
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xff2563eb),
              Color(0xff06b6d4),
            ],
          ),
        ),
        child: SafeArea(
          child: Obx(() {
            final controller = _userController;

            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.two_wheeler,
                      size: 60,
                      color: Color(0xff2563eb),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'MotoApp',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Gestión de Motocicletas',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 48),
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const Text(
                            'Iniciar Sesión',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff0f172a),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Ingresa tus credenciales para continuar',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xff0f172a),
                            ),
                          ),
                          const SizedBox(height: 32),
                          _buildLoginField(
                            controller: _usernameController,
                            label: 'Usuario',
                            icon: Icons.person_outline,
                            validator: (value) =>
                            value!.isEmpty
                                ? 'Campo requerido'
                                : null,
                          ),
                          const SizedBox(height: 20),
                          _buildLoginField(
                            controller: _passwordController,
                            label: 'Contraseña',
                            icon: Icons.lock_outline,
                            obscureText: true,
                            validator: (value) =>
                            value!.isEmpty
                                ? 'Campo requerido'
                                : null,
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: controller.isLoading.value
                                  ? null
                                  : _submitLogin,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xff2563eb),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 2,
                              ),
                              child: controller.isLoading.value
                                  ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              )
                                  : const Text(
                                'Iniciar Sesión',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (controller.error.value.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 24),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xfffef2f2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xfffecaca)),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                              Icons.error_outline, color: Color(0xffdc2626),
                              size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              controller.error.value,
                              style: const TextStyle(color: Color(0xffdc2626)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 48),
                  const Text(
                    '© 2024 MotoApp - Todos los derechos reservados',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildLoginField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      style: const TextStyle(
        color: Color(0xff0f172a),
        fontSize: 16,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xff0f172a)),
        prefixIcon: Icon(icon, color: const Color(0xff0f172a)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xffe2e8f0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xffe2e8f0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xff2563eb)),
        ),
        filled: true,
        fillColor: const Color(0xfff8fafc),
      ),
      validator: validator,
    );
  }
}