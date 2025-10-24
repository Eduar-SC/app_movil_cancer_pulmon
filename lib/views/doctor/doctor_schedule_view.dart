import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/doctor_drawer.dart';

class DoctorScheduleView extends StatelessWidget {
  const DoctorScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    final citasHoy = [
      {"hora": "09:00 AM", "paciente": "Eduar Siquita", "motivo": "Control general"},
      {"hora": "11:30 AM", "paciente": "Lucía Torres", "motivo": "Revisión radiografía"},
      {"hora": "03:00 PM", "paciente": "Carlos López", "motivo": "Seguimiento de tratamiento"},
    ];

    final horariosDisponibles = [
      "08:00 AM - 09:00 AM",
      "10:00 AM - 11:00 AM",
      "02:00 PM - 03:00 PM",
      "04:00 PM - 05:00 PM",
    ];

    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        foregroundColor: AppColors.lightBg,
        title: const Text("Horario y Citas"),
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
            // 🗓️ Citas programadas para hoy
            const Text(
              "Citas programadas para hoy",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: citasHoy.length,
              itemBuilder: (context, index) {
                final c = citasHoy[index];
                return _buildCitaCard(
                  hora: c["hora"]!,
                  paciente: c["paciente"]!,
                  motivo: c["motivo"]!,
                );
              },
            ),

            const SizedBox(height: 30),

            // ⏰ Horarios disponibles
            const Text(
              "Horarios disponibles",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: horariosDisponibles.map((h) {
                return Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.darkBg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    h,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),

            // ➕ Botón para agregar nuevo horario
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  _mostrarDialogoNuevoHorario(context);
                },
                icon: const Icon(Icons.add),
                label: const Text("Agregar horario disponible"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.darkBg,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🧩 Tarjeta individual de cita
  Widget _buildCitaCard({
    required String hora,
    required String paciente,
    required String motivo,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: AppColors.darkBg.withOpacity(0.15),
            child: const Icon(Icons.person, color: Colors.black),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(paciente,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                Text("Hora: $hora",
                    style: const TextStyle(color: Colors.black54)),
                Text("Motivo: $motivo",
                    style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.check_circle_outline),
            color: Colors.green,
            tooltip: "Marcar como atendido",
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  // 🕐 Dialogo para agregar horario
  void _mostrarDialogoNuevoHorario(BuildContext context) {
    final TextEditingController horarioController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Nuevo horario disponible"),
        content: TextField(
          controller: horarioController,
          decoration: const InputDecoration(
            hintText: "Ejemplo: 05:00 PM - 06:00 PM",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Horario agregado exitosamente")),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.darkBg,
              foregroundColor: Colors.white,
            ),
            child: const Text("Guardar"),
          ),
        ],
      ),
    );
  }
}
