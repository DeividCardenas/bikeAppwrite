import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:users/controllers/bike_controller.dart';
import 'package:users/model/bike_model.dart';
import 'package:users/presentation/pages/bike_management_page.dart';

class BikesListPage extends StatelessWidget {
  BikesListPage({super.key});

  final BikeController bikeController = Get.find<BikeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8fafc),
      appBar: AppBar(
        title: const Text(
          'Lista de Motocicletas',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xff2563eb),
        elevation: 0,
        centerTitle: true,
        actions: [
          Obx(() {
            final loading = bikeController.isLoading.value;
            return IconButton(
              icon: loading
                  ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
                  : const Icon(Icons.refresh, color: Colors.white),
              onPressed: loading ? null : () => bikeController.fetchBikes(),
              tooltip: 'Actualizar lista',
            );
          }),
        ],
      ),
      floatingActionButton: Obx(() {
        final loading = bikeController.isLoading.value;
        return FloatingActionButton(
          onPressed: loading
              ? null
              : () async {
            // Navegar a la página de gestión y refrescar al volver
            await Get.to(() => BikeManagementPage());
            await bikeController.fetchBikes();
          },
          backgroundColor: const Color(0xff06b6d4),
          foregroundColor: Colors.white,
          child: const Icon(Icons.add),
        );
      }),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header informativo
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xff2563eb), Color(0xff06b6d4)],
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
                    child: const Icon(
                      Icons.two_wheeler,
                      color: Color(0xff2563eb),
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Gestión de Motocicletas',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Obx(() {
                          return Text(
                            'Total: ${bikeController.bikes.length} motocicletas registradas',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.white70,
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Lista de motocicletas con RefreshIndicator
            Expanded(
              child: Obx(() {
                final controller = bikeController;

                if (controller.isLoading.value && controller.bikes.isEmpty) {
                  // Estado de carga inicial
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xff2563eb)),
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Cargando motocicletas...',
                          style: TextStyle(
                            color: Color(0xff64748b),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (controller.error.value.isNotEmpty && controller.bikes.isEmpty) {
                  // Error y no hay datos en caché
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xfffef2f2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xfffecaca)),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Color(0xffdc2626),
                            size: 48,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Error al cargar las motocicletas',
                            style: TextStyle(
                              color: Color(0xffdc2626),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            controller.error.value,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color(0xffdc2626),
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => controller.fetchBikes(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xffdc2626),
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Reintentar'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                // Si no hay error y la lista está vacía
                if (controller.bikes.isEmpty) {
                  return Center(
                    child: Container(
                      padding: const EdgeInsets.all(32),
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
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.two_wheeler,
                            color: Color(0xff64748b),
                            size: 64,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'No hay motocicletas registradas',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff64748b),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Presiona el botón + para agregar la primera motocicleta',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xff94a3b8),
                            ),
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () async {
                              await Get.to(() => BikeManagementPage());
                              await bikeController.fetchBikes();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff06b6d4),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                            ),
                            child: const Text('Agregar Motocicleta'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                // Lista con RefreshIndicator
                return RefreshIndicator(
                  color: const Color(0xff2563eb),
                  onRefresh: () async => await controller.fetchBikes(),
                  child: ListView.separated(
                    itemCount: controller.bikes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final bike = controller.bikes[index];
                      return _buildBikeCard(bike, controller);
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBikeCard(BikeModel bike, BikeController controller) {
    return Container(
      margin: const EdgeInsets.only(bottom: 0),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () async {
            await Get.to(() => BikeManagementPage(), arguments: bike);
            await controller.fetchBikes(); // refrescar al volver
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Icono de la motocicleta
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xfff0f9ff),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xffe0f2fe)),
                  ),
                  child: const Icon(
                    Icons.motorcycle,
                    color: Color(0xff06b6d4),
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),

                // Información de la motocicleta
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bike.bikeName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff0f172a),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        bike.bikeBrand,
                        style: const TextStyle(
                          color: Color(0xff64748b),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildInfoChip(
                            '${bike.engineDisplacement}cc',
                            Icons.speed,
                            const Color(0xffdcfce7),
                            const Color(0xff166534),
                          ),
                          const SizedBox(width: 8),
                          _buildInfoChip(
                            bike.bikeColor,
                            Icons.color_lens,
                            const Color(0xfffef7cd),
                            const Color(0xff854d0e),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Botones de acción
                Column(
                  children: [
                    IconButton(
                      onPressed: () async {
                        await Get.to(() => BikeManagementPage(), arguments: bike);
                        await controller.fetchBikes();
                      },
                      icon: const Icon(Icons.edit),
                      color: const Color(0xff2563eb),
                      tooltip: 'Editar',
                    ),
                    IconButton(
                      onPressed: () => _showDeleteDialog(bike, controller),
                      icon: const Icon(Icons.delete),
                      color: const Color(0xffdc2626),
                      tooltip: 'Eliminar',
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

  Widget _buildInfoChip(String text, IconData icon, Color backgroundColor, Color iconColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: iconColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: iconColor,
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BikeModel bike, BikeController controller) {
    Get.dialog(
      AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning, color: Color(0xffdc2626)),
            SizedBox(width: 8),
            Text('Confirmar Eliminación'),
          ],
        ),
        content: Text(
          '¿Estás seguro de que quieres eliminar la motocicleta "${bike.bikeName}"? Esta acción no se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              Get.back();
              // Llamamos al controlador y esperamos el resultado booleano
              final success = await controller.deleteBike(bike.id);
              if (success) {
                Get.snackbar(
                  'Eliminada',
                  'Motocicleta eliminada correctamente',
                  backgroundColor: const Color(0xff10b981),
                  colorText: Colors.white,
                );
              } else {
                Get.snackbar(
                  'Error',
                  controller.error.value.isNotEmpty ? controller.error.value : 'No se pudo eliminar',
                  backgroundColor: const Color(0xffdc2626),
                  colorText: Colors.white,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffdc2626),
              foregroundColor: Colors.white,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
