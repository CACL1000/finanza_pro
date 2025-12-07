import 'package:flutter/material.dart';

class CreditsScreen extends StatelessWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créditos'),
        backgroundColor: Colors.green.shade50,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo o Icono de la App
              const Icon(
                Icons.school,
                size: 80,
                color: Colors.green,
              ),
              const SizedBox(height: 20),
              const Text(
                'FinanzaPro',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const Text(
                'Versão 1.0.0',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 40),
              
              const Text(
                'Projeto Desenvolvido por:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Tarjeta de Desarrolladores
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  child: Column(
                    children: [
                      _buildDeveloperRow('Camilo Leon', Icons.code),
                      const Divider(),
                      _buildDeveloperRow('Sabrina Silva', Icons.design_services),
                      const Divider(),
                      _buildDeveloperRow('Ryan Mendez', Icons.bug_report),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 40),
              const Text(
                'IFSULDEMINAS',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const Text(
                'Projeto Educacional - Flutter',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeveloperRow(String name, IconData icon) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.green.shade100,
        child: Icon(icon, color: Colors.green.shade800),
      ),
      title: Text(
        name,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.check_circle, color: Colors.green, size: 18),
    );
  }
}