import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/patient_drawer.dart';

class PatientAppointmentsView extends StatelessWidget {
  const PatientAppointmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔹 Horarios de ejemplo (luego vendrán del backend)
    final horariosDisponibles = [
      "09:00 AM",
      "10:00 AM",
      "11:30 AM",
      "02:00 PM",
      "03:30 PM",
      "04:30 PM",
    ];

    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        title: const Text("Citas Médicas"),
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
              // 🩺 Sección: Citas agendadas
              const Text(
                "Tus próximas citas",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              _buildAppointmentCard(
                fecha: "30 de octubre de 2025",
                hora: "10:00 AM",
                doctor: "Dr. Carlos Pérez",
                motivo: "Control pulmonar",
              ),
              const SizedBox(height: 12),
              _buildAppointmentCard(
                fecha: "5 de noviembre de 2025",
                hora: "3:00 PM",
                doctor: "Dra. Mariana Torres",
                motivo: "Revisión post análisis",
              ),

              const SizedBox(height: 30),

              // 📅 Sección: Agendar nueva cita
              const Text(
                "Agendar nueva cita",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              _buildDropdownField(
                label: "Selecciona el doctor",
                items: const [
                  "Dr. Carlos Pérez - Neumología",
                  "Dra. Mariana Torres - Radiología",
                  "Dr. José Ramos - Medicina Interna",
                ],
              ),
              const SizedBox(height: 18),

              // ⏰ Horarios de atención del doctor
              const Text(
                "Horarios de atención",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black12),
                ),
                child: const Text(
                  "Lunes a Viernes: 9:00 AM – 5:00 PM\nSábados: 9:00 AM – 12:00 PM",
                  style: TextStyle(fontSize: 15, height: 1.4),
                ),
              ),
              const SizedBox(height: 20),

              // 🕒 Selección de horario disponible
              const Text(
                "Horarios disponibles",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: horariosDisponibles
                    .map(
                      (h) => ChoiceChip(
                    label: Text(h),
                    selected: false, // (luego dinámico)
                    backgroundColor: Colors.white,
                    selectedColor: AppColors.darkBg,
                    labelStyle: const TextStyle(color: Colors.black),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: const BorderSide(color: Colors.black26),
                    ),
                    onSelected: (_) {},
                  ),
                )
                    .toList(),
              ),

              const SizedBox(height: 24),

              // 🔹 Motivo de la cita
              _buildField(
                label: "Motivo de la cita",
                hint: "Ej: Control de tos o dificultad respiratoria",
                maxLines: 2,
              ),

              const SizedBox(height: 28),

              // 🕓 Botón Agendar
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add_circle_outline),
                  label: const Text("Agendar Cita"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkBg,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 📝 Nota informativa
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Text(
                  "💡 Consejo: selecciona un horario disponible según la especialidad del doctor. "
                      "Si no hay horarios libres, puedes intentar otro día o especialista.",
                  style: TextStyle(fontSize: 15, height: 1.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Tarjeta de cita existente
  Widget _buildAppointmentCard({
    required String fecha,
    required String hora,
    required String doctor,
    required String motivo,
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
          const Icon(Icons.calendar_today, color: Colors.black87, size: 36),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  motivo,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "$fecha - $hora",
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  "Médico: $doctor",
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Campo de texto reutilizable
  Widget _buildField({
    required String label,
    required String hint,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        TextField(
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.black12),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.black12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: AppColors.darkBg, width: 1.2),
            ),
          ),
        ),
      ],
    );
  }

  // 🔻 Menú desplegable
  Widget _buildDropdownField({
    required String label,
    required List<String> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black12),
          ),
          child: DropdownButtonFormField<String>(
            decoration: const InputDecoration(border: InputBorder.none),
            dropdownColor: Colors.white,
            hint: const Text("Selecciona un doctor"),
            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (value) {},
          ),
        ),
      ],
    );
  }
}
