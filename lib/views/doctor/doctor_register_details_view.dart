import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class DoctorRegisterDetailsView extends StatelessWidget {
  const DoctorRegisterDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        backgroundColor: AppColors.darkBg,
        title: const Text('Datos Profesionales'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),
            _buildField('Especialidad'),
            const SizedBox(height: 12),
            _buildField('Hospital'),
            const SizedBox(height: 12),
            _buildField('Descripción', maxLines: 3),
            const SizedBox(height: 25),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  // 🔹 Aquí luego conectarás con el backend Flask o API REST
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Datos guardados correctamente'),
                    ),
                  );
                  Navigator.pushNamed(context, '/doctor/home');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lightBg,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Guardar',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🧩 Campo de texto reutilizable
  Widget _buildField(String label, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      style: TextStyle(color: AppColors.lightBg),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: AppColors.lightBg),
        filled: true,
        fillColor: AppColors.darkBg,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightBg),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.lightBg, width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
