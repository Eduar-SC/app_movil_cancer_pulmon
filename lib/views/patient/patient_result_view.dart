import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/patient_drawer.dart';

class PatientResultView extends StatelessWidget {
  const PatientResultView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        title: const Text("Resultados de Análisis"),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: const PatientDrawer(),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          color: AppColors.lightBg,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Tus últimos análisis",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // 🔹 Lista de resultados simulados
              _buildResultCard(
                fecha: "22 de octubre de 2025",
                diagnostico: "Tejido pulmonar sano",
                confianza: 95.4,
                color: Colors.green,
              ),
              const SizedBox(height: 12),

              _buildResultCard(
                fecha: "15 de octubre de 2025",
                diagnostico: "Posible nódulo detectado",
                confianza: 81.2,
                color: Colors.orange,
              ),
              const SizedBox(height: 12),

              _buildResultCard(
                fecha: "01 de octubre de 2025",
                diagnostico: "Signos de inflamación leve",
                confianza: 88.9,
                color: Colors.blueGrey,
              ),
              const SizedBox(height: 24),

              const Text(
                "Recuerda:",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Estos resultados son solo referenciales. "
                    "Consulta siempre con tu médico para una evaluación profesional.",
                style: TextStyle(fontSize: 15, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🧱 Widget auxiliar para tarjetas de resultado
  Widget _buildResultCard({
    required String fecha,
    required String diagnostico,
    required double confianza,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.insert_chart, color: color, size: 40),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  diagnostico,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Confianza: ${confianza.toStringAsFixed(1)}%",
                  style: TextStyle(
                    fontSize: 14,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Fecha: $fecha",
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
