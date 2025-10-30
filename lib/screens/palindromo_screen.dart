import 'package:flutter/material.dart';
import 'package:pilas_app/utils/pilas_util.dart';
import 'package:google_fonts/google_fonts.dart';

class PalindromoScreen extends StatefulWidget {
  @override
  _PalindromoScreenState createState() => _PalindromoScreenState();
}

class _PalindromoScreenState extends State<PalindromoScreen> {
  final TextEditingController _controller = TextEditingController();
  String resultado = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Verificar palíndromo')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: 'Ingresa una palabra',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                    prefixIcon: Icon(Icons.sort_by_alpha),
                  ),
                  style: GoogleFonts.poppins(),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  resultado = esPalindromo(_controller.text) ? "✅ Es palíndromo" : "❌ No es palíndromo";
                });
              },
              child: const Text('Verificar'),
            ),
            const SizedBox(height: 30),
            Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resultado:',
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Theme.of(context).primaryColorDark),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      resultado.isEmpty ? '' : resultado,
                      style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}