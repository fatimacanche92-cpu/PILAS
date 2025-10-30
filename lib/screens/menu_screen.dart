import 'package:flutter/material.dart';
import 'package:pilas_app/screens/invertir_palabra_screen.dart';
import 'package:pilas_app/screens/palindromo_screen.dart';
import 'package:pilas_app/screens/sumar_numeros_screen.dart';
import 'package:pilas_app/screens/reemplazar_pila_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class MenuScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Menú de Ejercicios con Pilas')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildMenuItem(context, '1. Invertir palabra', Icons.text_fields, InvertirPalabraScreen()),
          _buildMenuItem(context, '2. Verificar palíndromo', Icons.sort_by_alpha, PalindromoScreen()),
          _buildMenuItem(context, '3. Sumar números grandes', Icons.add_circle_outline, SumarNumerosScreen()),
          _buildMenuItem(context, '4. Reemplazar valor en pila', Icons.swap_horiz, ReemplazarPilaScreen()),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon, Widget screen) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 4.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
        borderRadius: BorderRadius.circular(12.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, size: 30.0, color: Theme.of(context).primaryColor),
              const SizedBox(width: 16.0),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(fontSize: 18.0, fontWeight: FontWeight.w500, color: Theme.of(context).primaryColorDark),
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 20.0, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}