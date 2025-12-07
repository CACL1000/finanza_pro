import 'package:flutter/material.dart';
import '../models/course_model.dart';
import 'quiz_screen.dart';

class LessonScreen extends StatefulWidget {
  final Module module;

  const LessonScreen({super.key, required this.module});

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  int _currentLessonIndex = 0;

  // Função para ir para a próxima lição ou para o Quiz
  void _nextPage() {
    if (_currentLessonIndex < widget.module.lessons.length - 1) {
      setState(() {
        _currentLessonIndex++;
      });
    } else {
      // Se for a última lição, vai para o Quiz
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => QuizScreen(module: widget.module),
        ),
      );
    }
  }

  // Função para voltar uma lição
  void _previousPage() {
    if (_currentLessonIndex > 0) {
      setState(() {
        _currentLessonIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentLesson = widget.module.lessons[_currentLessonIndex];
    final isLastLesson = _currentLessonIndex == widget.module.lessons.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.module.title),
        // Barra de progresso linear no topo
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: LinearProgressIndicator(
            value: (_currentLessonIndex + 1) / widget.module.lessons.length,
            backgroundColor: Colors.green.shade100,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Indicador de qual lição estamos (Ex: Lição 1 de 2)
            Text(
              'Lição ${_currentLessonIndex + 1} de ${widget.module.lessons.length}',
              style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // Título da Lição
            Text(
              currentLesson.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 20),
            
            // Conteúdo da Lição (Com scroll caso o texto seja longo)
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  currentLesson.content,
                  style: const TextStyle(fontSize: 18, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Botões de Navegação
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Botão Voltar (só aparece se não for a primeira lição)
                if (_currentLessonIndex > 0)
                  OutlinedButton.icon(
                    onPressed: _previousPage,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Anterior'),
                  )
                else
                  const SizedBox(), // Espaço vazio para manter o alinhamento

                // Botão Próximo / Quiz
                ElevatedButton.icon(
                  onPressed: _nextPage,
                  icon: Icon(isLastLesson ? Icons.quiz : Icons.arrow_forward),
                  label: Text(isLastLesson ? 'Ir para o Quiz' : 'Próxima'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}