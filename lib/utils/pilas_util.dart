String invertirPalabra(String palabra) {
  List<String> pila = [];
  for (var letra in palabra.split('')) pila.add(letra);
  String invertida = "";
  while (pila.isNotEmpty) invertida += pila.removeLast();
  return invertida;
}

bool esPalindromo(String palabra) {
  palabra = palabra.toLowerCase().replaceAll(" ", "");
  List<String> pila = palabra.split('');
  String invertida = "";
  while (pila.isNotEmpty) invertida += pila.removeLast();
  return palabra == invertida;
}

Map<String, dynamic> sumarNumerosGrandes(String n1, String n2) {
  List<int> pila1 = n1.split('').map(int.parse).toList();
  List<int> pila2 = n2.split('').map(int.parse).toList();
  List<int> resultadoLista = [];
  int acarreo = 0;
  List<String> procedimiento = [];

  procedimiento.add("Pila 1: $pila1");
  procedimiento.add("Pila 2: $pila2");
  procedimiento.add("Acarreo inicial: $acarreo");
  procedimiento.add("--------------------");

  while (pila1.isNotEmpty || pila2.isNotEmpty || acarreo != 0) {
    int d1 = pila1.isNotEmpty ? pila1.removeLast() : 0;
    procedimiento.add("Sacamos de Pila 1: $d1 (Pila 1 restante: $pila1)");
    int d2 = pila2.isNotEmpty ? pila2.removeLast() : 0;
    procedimiento.add("Sacamos de Pila 2: $d2 (Pila 2 restante: $pila2)");
    
    int suma = d1 + d2 + acarreo;
    procedimiento.add("Suma: $d1 + $d2 + $acarreo = $suma");
    
    resultadoLista.insert(0, suma % 10);
    acarreo = suma ~/ 10;
    
    procedimiento.add("Resultado parcial: $resultadoLista");
    procedimiento.add("Nuevo acarreo: $acarreo");
    procedimiento.add("--------------------");
  }

  return {'resultado': resultadoLista.join(), 'procedimiento': procedimiento};
}

void reemplazar(List<int> pila, int viejo, int nuevo) {
  List<int> aux = [];
  while (pila.isNotEmpty) {
    int valor = pila.removeLast();
    if (valor == viejo) valor = nuevo;
    aux.add(valor);
  }
  while (aux.isNotEmpty) pila.add(aux.removeLast());
}
