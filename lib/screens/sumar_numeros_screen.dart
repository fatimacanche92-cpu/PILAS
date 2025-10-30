import 'package:flutter/material.dart';
import 'package:pilas_app/utils/pilas_util.dart';
import 'package:google_fonts/google_fonts.dart';

class SumarNumerosScreen extends StatefulWidget {
  @override
  _SumarNumerosScreenState createState() => _SumarNumerosScreenState();
}

class _SumarNumerosScreenState extends State<SumarNumerosScreen> {
  final TextEditingController _num1 = TextEditingController();
  final TextEditingController _num2 = TextEditingController();
  String resultado = "";
  List<String> procedimiento = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sumar números grandes')),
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
                child: Column(
                  children: [
                    TextField(
                      controller: _num1,
                      decoration: InputDecoration(
                        labelText: 'Número 1',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                        prefixIcon: Icon(Icons.looks_one),
                      ),
                      keyboardType: TextInputType.number,
                      style: GoogleFonts.poppins(),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: _num2,
                      decoration: InputDecoration(
                        labelText: 'Número 2',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                        prefixIcon: Icon(Icons.looks_two),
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
                  Map<String, dynamic> res = sumarNumerosGrandes(_num1.text, _num2.text);
                  resultado = res['resultado'];
                  procedimiento = res['procedimiento'];
                });
              },
              child: const Text('Sumar'),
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
            const SizedBox(height: 20),
            if (procedimiento.isNotEmpty)
              Expanded(
                child: Card(
                  elevation: 4.0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Procedimiento:',
                          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Theme.of(context).primaryColorDark),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: ListView.builder(
                            itemCount: procedimiento.length,
                            itemBuilder: (context, index) {
                              return Text(procedimiento[index], style: GoogleFonts.poppins());
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}