import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:users/controllers/bike_controller.dart';
import 'package:users/model/bike_model.dart';

class BikeManagementPage extends StatefulWidget {
  const BikeManagementPage({super.key});

  @override
  State<BikeManagementPage> createState() => _BikeManagementPageState();
}

class _BikeManagementPageState extends State<BikeManagementPage> {
  final _formKey = GlobalKey<FormState>();
  final _bikeNameController = TextEditingController();
  final _bikeDescriptionController = TextEditingController();
  final _engineDisplacementController = TextEditingController();
  final _bikeColorController = TextEditingController();
  final _bikeBrandController = TextEditingController();

  late final BikeController _controller;
  BikeModel? _editingBike;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<BikeController>();

    final bike = Get.arguments as BikeModel?;
    if (bike != null) {
      _loadBikeData(bike);
    }
  }

  @override
  void dispose() {
    _bikeNameController.dispose();
    _bikeDescriptionController.dispose();
    _engineDisplacementController.dispose();
    _bikeColorController.dispose();
    _bikeBrandController.dispose();
    super.dispose();
  }

  void _clearForm() {
    _bikeNameController.clear();
    _bikeDescriptionController.clear();
    _engineDisplacementController.clear();
    _bikeColorController.clear();
    _bikeBrandController.clear();
    _editingBike = null;
    _isEditing = false;
    setState(() {});
  }

  void _loadBikeData(BikeModel bike) {
    _bikeNameController.text = bike.bikeName;
    _bikeDescriptionController.text = bike.bikeDescription;
    _engineDisplacementController.text = bike.engineDisplacement.toString();
    _bikeColorController.text = bike.bikeColor;
    _bikeBrandController.text = bike.bikeBrand;
    _editingBike = bike;
    _isEditing = true;
    setState(() {});
  }

  Future<void> _submitBike() async {
    // Cerrar teclado
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    // Validar y parsear cilindrada
    final displacementText = _engineDisplacementController.text.trim();
    final displacement = int.tryParse(displacementText);
    if (displacement == null) {
      Get.snackbar(
        'Error',
        'La cilindrada debe ser un número válido',
        backgroundColor: const Color(0xffdc2626),
        colorText: Colors.white,
      );
      return;
    }

    final bike = BikeModel(
      id: _editingBike?.id ?? '',
      bikeName: _bikeNameController.text.trim(),
      bikeDescription: _bikeDescriptionController.text.trim(),
      engineDisplacement: displacement,
      bikeColor: _bikeColorController.text.trim(),
      bikeBrand: _bikeBrandController.text.trim(),
    );

    // Llamada al controller y feedback según resultado
    bool success = false;
    if (_isEditing && _editingBike != null) {
      success = await _controller.updateBike(_editingBike!.id, bike);
      if (success) {
        await _controller.fetchBikes();
        Get.back();
        Get.snackbar(
          '¡Éxito!',
          'Motocicleta actualizada correctamente',
          backgroundColor: const Color(0xff10b981),
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Error',
          _controller.error.value.isNotEmpty ? _controller.error.value : 'No se pudo actualizar',
          backgroundColor: const Color(0xffdc2626),
          colorText: Colors.white,
        );
      }
    } else {
      success = await _controller.addBike(bike);
      if (success) {
        await _controller.fetchBikes();
        Get.back();
        Get.snackbar(
          '¡Éxito!',
          'Motocicleta agregada correctamente',
          backgroundColor: const Color(0xff10b981),
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Error',
          _controller.error.value.isNotEmpty ? _controller.error.value : 'No se pudo guardar',
          backgroundColor: const Color(0xffdc2626),
          colorText: Colors.white,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8fafc),
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Editar Motocicleta' : 'Agregar Motocicleta',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xff2563eb),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Obx(() {
        final isLoading = _controller.isLoading.value;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xff06b6d4), Color(0xff2563eb)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _isEditing ? Icons.edit : Icons.two_wheeler,
                          color: const Color(0xff06b6d4),
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isEditing ? 'Editando Motocicleta' : 'Nueva Motocicleta',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _isEditing
                                  ? 'Modifica los datos de la motocicleta existente'
                                  : 'Registra una nueva motocicleta en el sistema',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Form container
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _bikeNameController,
                              label: 'Nombre de la Motocicleta',
                              icon: Icons.two_wheeler,
                              validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _bikeBrandController,
                              label: 'Marca',
                              icon: Icons.branding_watermark,
                              validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        controller: _bikeDescriptionController,
                        label: 'Descripción',
                        icon: Icons.description,
                        maxLines: 3,
                        validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _engineDisplacementController,
                              label: 'Cilindrada (cc)',
                              icon: Icons.speed,
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value!.isEmpty) return 'Campo requerido';
                                if (int.tryParse(value) == null) return 'Debe ser un número';
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildTextField(
                              controller: _bikeColorController,
                              label: 'Color',
                              icon: Icons.color_lens,
                              validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _submitBike,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff06b6d4),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        child: isLoading
                            ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                            : Text(
                          _isEditing ? 'Actualizar' : 'Guardar',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    if (_isEditing) ...[
                      const SizedBox(width: 16),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: isLoading ? null : _clearForm,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: const BorderSide(color: Color(0xff64748b)),
                          ),
                          child: const Text(
                            'Cancelar',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xff64748b),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),

                // Error message
                if (_controller.error.value.isNotEmpty)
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
                        const Icon(Icons.error_outline, color: Color(0xffdc2626), size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _controller.error.value,
                            style: const TextStyle(color: Color(0xffdc2626)),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Color(0xff0f172a), fontSize: 16),
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xff64748b)),
        prefixIcon: Icon(icon, color: const Color(0xff64748b)),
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
          borderSide: const BorderSide(color: Color(0xff06b6d4)),
        ),
        filled: true,
        fillColor: const Color(0xfff8fafc),
      ),
    );
  }
}
