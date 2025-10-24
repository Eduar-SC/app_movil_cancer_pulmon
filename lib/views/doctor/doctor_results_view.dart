import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/doctor_drawer.dart';

class DoctorResultsView extends StatelessWidget {
  const DoctorResultsView({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔹 Datos simulados (luego vendrán del backend)
    final resultados = [
      {
        "paciente": "Lucía Torres",
        "fecha": "15 Oct 2025",
        "resultado": "Posible lesión pulmonar",
        "precision": "87%",
        "imagen": "https://via.placeholder.com/150",
      },
      {
        "paciente": "Carlos López",
        "fecha": "13 Oct 2025",
        "resultado": "Sin indicios de cáncer",
        "precision": "94%",
        "imagen": "https://via.placeholder.com/150",
      },
      {
        "paciente": "Eduar Siquita",
        "fecha": "10 Oct 2025",
        "resultado": "Sombra detectada, requiere revisión",
        "precision": "76%",
        "imagen": "https://via.placeholder.com/150",
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        foregroundColor: AppColors.lightBg,
        title: const Text("Resultados de Análisis"),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: const DoctorDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Análisis recibidos de pacientes",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // 🔍 Campo de búsqueda
            TextField(
              decoration: InputDecoration(
                hintText: "Buscar por nombre de paciente...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.black12),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 🧾 Lista de resultados
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: resultados.length,
              itemBuilder: (context, index) {
                final r = resultados[index];
                return _buildResultCard(
                  paciente: r["paciente"].toString(),
                  fecha: r["fecha"].toString(),
                  resultado: r["resultado"].toString(),
                  precision: r["precision"].toString(),
                  imagenUrl: r["imagen"].toString(),
                  context: context,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // 🧩 Tarjeta individual de resultado responsive
  Widget _buildResultCard({
    required String paciente,
    required String fecha,
    required String resultado,
    required String precision,
    required String imagenUrl,
    required BuildContext context,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isNarrow = constraints.maxWidth < 360;

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black12),
            boxShadow: [
              BoxShadow(
                color: Colors.black12.withOpacity(0.08),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: isNarrow
              ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    imagenUrl,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _resultTextSection(paciente, fecha, resultado, precision),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: const Icon(Icons.visibility_outlined),
                  color: AppColors.darkBg,
                  tooltip: "Ver análisis detallado",
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => _buildDetailDialog(
                          context, paciente, resultado, precision, imagenUrl),
                    );
                  },
                ),
              ),
            ],
          )
              : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  imagenUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: _resultTextSection(paciente, fecha, resultado, precision)),
              IconButton(
                icon: const Icon(Icons.visibility_outlined),
                color: AppColors.darkBg,
                tooltip: "Ver análisis detallado",
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => _buildDetailDialog(
                        context, paciente, resultado, precision, imagenUrl),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _resultTextSection(String paciente, String fecha, String resultado, String precision) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          paciente,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Fecha: $fecha",
          style: const TextStyle(color: Colors.black54, fontSize: 13),
        ),
        const SizedBox(height: 6),
        Text(
          resultado,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Precisión del modelo: $precision",
          style: const TextStyle(
            color: Colors.blueGrey,
            fontSize: 13,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailDialog(
      BuildContext context, String paciente, String resultado, String precision, String imagenUrl) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text("Análisis de $paciente"),
      content: SingleChildScrollView(
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(imagenUrl, height: 180, fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            Text(
              resultado,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "Precisión del modelo: $precision",
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 16),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: "Agregar observaciones del doctor...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cerrar"),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Observaciones guardadas (simulado)"),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.darkBg,
            foregroundColor: AppColors.lightBg,
          ),
          child: const Text("Guardar"),
        ),
      ],
    );
  }
}
