import 'package:flutter/material.dart';
import 'package:pilas_app/utils/pilas_util.dart';
import 'package:google_fonts/google_fonts.dart';

class ReemplazarPilaScreen extends StatefulWidget {
  @override
  _ReemplazarPilaScreenState createState() => _ReemplazarPilaScreenState();
}

class _ReemplazarPilaScreenState extends State<ReemplazarPilaScreen> {
  final TextEditingController _elementos = TextEditingController();
  final TextEditingController _viejo = TextEditingController();
  final TextEditingController _nuevo = TextEditingController();
  List<int> pila = [];
  String pilaOriginalString = "";
  String resultado = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reemplazar valor en pila')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 4.0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _elementos,
                        decoration: InputDecoration(
                          labelText: 'Elementos (separados por espacio)',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                          prefixIcon: Icon(Icons.list),
                        ),
                        style: GoogleFonts.poppins(),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _viejo,
                        decoration: InputDecoration(
                          labelText: 'Número a reemplazar',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                          prefixIcon: Icon(Icons.find_replace),
                        ),
                        keyboardType: TextInputType.number,
                        style: GoogleFonts.poppins(),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _nuevo,
                        decoration: InputDecoration(
                          labelText: 'Número nuevo',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                          prefixIcon: Icon(Icons.add_circle_outline),
                        ),
                        keyboardType: TextInputType.number,
                        style: GoogleFonts.poppins(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    List<int> tempPila = _elementos.text.split(' ').map(int.parse).toList();
                    pilaOriginalString = tempPila.join(' ');
                    pila = List.from(tempPila);
                    reemplazar(pila, int.parse(_viejo.text), int.parse(_nuevo.text));
                    resultado = pila.join(' ');
                  });
                },
                child: const Text('Reemplazar'),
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
                        'Pila original:',
                        style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Theme.of(context).primaryColorDark),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        pilaOriginalString.isEmpty ? '' : pilaOriginalString,
                        style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        'Pila modificada:',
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
      ),
    );
  }
}