import 'package:flutter/material.dart';
import '../data/course_data.dart';
import '../services/progress_service.dart'; // Importamos el servicio
import 'lesson_screen.dart';

class ModuleListScreen extends StatefulWidget {
  const ModuleListScreen({super.key});

  @override
  State<ModuleListScreen> createState() => _ModuleListScreenState();
}

class _ModuleListScreenState extends State<ModuleListScreen> {
  List<String> _completedModules = [];

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  // Carrega o progresso ao abrir a tela
  Future<void> _loadProgress() async {
    final completed = await ProgressService().getCompletedModules();
    setState(() {
      _completedModules = completed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trilha de Aprendizado'),
        backgroundColor: Colors.green.shade50,
        elevation: 0,
        actions: [
          // Botãozinho extra para atualizar caso volte de um quiz
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadProgress,
            tooltip: 'Atualizar Progresso',
          )
        ],
      ),
      backgroundColor: Colors.green.shade50,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courseModules.length,
        itemBuilder: (context, index) {
          final module = courseModules[index];
          
          // Verificamos se este módulo está na lista de concluídos
          final isCompleted = _completedModules.contains(module.id);

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              // Borda verde se completou
              side: isCompleted 
                  ? const BorderSide(color: Colors.green, width: 2) 
                  : BorderSide.none,
            ),
            child: InkWell(
              onTap: () async {
                // Usamos await para recarregar quando voltar do quiz
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LessonScreen(module: module),
                  ),
                );
                // Ao voltar, atualiza a lista
                _loadProgress();
              },
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    // ICONO (Muda para Check se completou)
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: isCompleted ? Colors.green : Colors.green.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isCompleted ? Icons.check : module.icon,
                        color: isCompleted ? Colors.white : Colors.green.shade800,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 20),
                    // TEXTOS
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            module.title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: isCompleted ? Colors.green.shade800 : Colors.black87,
                              decoration: isCompleted ? TextDecoration.none : null, // Opcional: riscar texto
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            isCompleted ? 'Módulo Concluído! 🎉' : module.description,
                            style: TextStyle(
                              color: isCompleted ? Colors.green : Colors.grey.shade600,
                              fontSize: 14,
                              fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    // FLECHITA O MEDALLA
                    Icon(
                      isCompleted ? Icons.military_tech : Icons.arrow_forward_ios, 
                      size: isCompleted ? 24 : 16, 
                      color: isCompleted ? Colors.amber : Colors.grey
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}