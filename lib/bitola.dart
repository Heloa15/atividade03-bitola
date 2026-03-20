import 'package:flutter/material.dart';

class Bitola extends StatefulWidget {
  const Bitola({super.key});

  @override
  State<Bitola> createState() => _BitolaState();
}

class _BitolaState extends State<Bitola> {
  double distancia = 0.0;
  double corrente = 0.0;

  double bitola110() {
    return (2 * corrente * distancia) / 294.64;
  }

  double bitola220() {
    return (2 * corrente * distancia) / 510.4;
  }

  void resultado() {
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.purple[50],
          title: const Text(
            "Resultado",
            style: TextStyle(color: Colors.purple),
          ),
          content: Text(
            "Bitola para 127V: ${bitola110().toStringAsFixed(2)} mm²\n"
            "Bitola para 220V: ${bitola220().toStringAsFixed(2)} mm²",
            style: const TextStyle(color: Colors.black87),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK", style: TextStyle(color: Colors.purple)),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[50],
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text("Calculadora de Bitola (mm²)"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Cálculo de Bitola de Fios",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),

            const SizedBox(height: 30),

            TextField(
              decoration: InputDecoration(
                labelText: "Distância (m)",
                labelStyle: const TextStyle(color: Colors.purple),
                border: const OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.purple.shade400),
                ),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                distancia = double.tryParse(value) ?? 0.0;
              },
            ),

            const SizedBox(height: 20),

            TextField(
              decoration: InputDecoration(
                labelText: "Corrente (A)",
                labelStyle: const TextStyle(color: Colors.purple),
                border: const OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.purple.shade400),
                ),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                corrente = double.tryParse(value) ?? 0.0;
              },
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              onPressed: resultado,
              child: const Text("Calcular"),
            ),

            const SizedBox(height: 20),

            Text(
              "110V: ${bitola110().toStringAsFixed(2)} mm²",
              style: const TextStyle(color: Color.fromARGB(255, 199, 108, 214)),
            ),
            Text(
              "220V: ${bitola220().toStringAsFixed(2)} mm²",
              style: const TextStyle(color: Color.fromARGB(255, 199, 108, 214)),
            ),
          ],
        ),
      ),
    );
  }
}
