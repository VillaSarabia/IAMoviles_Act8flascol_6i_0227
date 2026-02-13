import 'package:flutter/material.dart';

void main() {
  runApp(const DeckTCGApp());
}

class DeckTCGApp extends StatelessWidget {
  const DeckTCGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Fondo de la pantalla ligeramente gris para que resalten los colores
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          title: const Text(
            "Coleccionables DeckTCG",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.indigo, // Un azul más profundo, tipo TCG
          actions: const [
            Icon(Icons.medical_services, color: Colors.white),
            SizedBox(width: 10),
            Icon(Icons.person, color: Colors.white),
            SizedBox(width: 15),
          ],
        ),
        body: Center(
          child: SingleChildScrollView( // Por si la pantalla es pequeña
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Primera Fila: Fuego y Rayo (Colores clásicos TCG)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildVerticalRectangle(const Color(0xFFFF5252), Icons.style, "Productos"),
                      const SizedBox(width: 20),
                      _buildVerticalRectangle(const Color(0xFFFFD740), Icons.shopping_cart, "Carrito"),
                    ],
                  ),
                  const SizedBox(height: 20), // Espacio entre filas
                  // Segunda Fila: Psíquico y Planta
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildVerticalRectangle(const Color(0xFFE040FB), Icons.auto_awesome, "Sobre nosotros"),
                      const SizedBox(width: 20),
                      _buildVerticalRectangle(const Color(0xFF69F0AE), Icons.verified, "Marcas"),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Tercera Fila: Agua y Oscuridad
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildVerticalRectangle(const Color(0xFF40C4FF), Icons.badge, "Perfil"),
                      const SizedBox(width: 20),
                      _buildVerticalRectangle(const Color(0xFF7C4DFF), Icons.forum, "Testimonios"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Método simplificado sin sombras y con colores temáticos
  Widget _buildVerticalRectangle(Color color, IconData icon, String label) {
    return Container(
      width: 130, // Un poco más ancho para mejor lectura
      height: 170,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        // Sombreado eliminado como solicitaste
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 45, color: Colors.white),
          const SizedBox(height: 15),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}