import 'package:flutter/material.dart';
import '../models/course_model.dart';
import 'result_screen.dart';
import '../services/progress_service.dart';

class QuizScreen extends StatefulWidget {
  final Module module;

  const QuizScreen({super.key, required this.module});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;

  void _answerQuestion(int selectedIndex) {
    if (_isAnswered) return; // Evita múltiplos cliques

    setState(() {
      _isAnswered = true;
      _selectedAnswerIndex = selectedIndex;

      // Verifica se acertou
      if (selectedIndex ==
          widget.module.quiz[_currentQuestionIndex].correctOptionIndex) {
        _score++;
      }
    });

    // Espera 1.5 segundos para o usuário ver a cor (feedback) e muda a pergunta
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (_currentQuestionIndex < widget.module.quiz.length - 1) {
        setState(() {
          _currentQuestionIndex++;
          _isAnswered = false;
          _selectedAnswerIndex = null;
        });
      } else {
        // Fim do Quiz

        // LÓGICA DE SALVAMENTO (NOVO)
        // Se acertou mais de 60%, marca como concluído
        double percentage = _score / widget.module.quiz.length;
        if (percentage >= 0.6) {
          ProgressService().markModuleAsCompleted(widget.module.id);
        }

        // Vai para a tela de resultados
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(
              score: _score,
              totalQuestions: widget.module.quiz.length,
              onRestart: () {},
            ),
          ),
        );
      }
    });
  }

  // Função auxiliar para definir a cor do botão da resposta
  Color _getButtonColor(int optionIndex, int correctIndex) {
    if (!_isAnswered) return Colors.white; // Estado normal

    if (optionIndex == correctIndex) {
      return Colors.green.shade100; // Resposta correta sempre fica verde claro
    }

    if (optionIndex == _selectedAnswerIndex && optionIndex != correctIndex) {
      return Colors.red.shade100; // Se clicou errado, fica vermelho claro
    }

    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.module.quiz[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Avaliação: ${widget.module.title}'),
        automaticallyImplyLeading:
            false, // Remove botão de voltar durante o quiz
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: LinearProgressIndicator(
            value: (_currentQuestionIndex + 1) / widget.module.quiz.length,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Contador de questões
            Text(
              'Questão ${_currentQuestionIndex + 1}/${widget.module.quiz.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Texto da Pergunta em um Card para destaque
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  currentQuestion.questionText,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Lista de Alternativas
            ...List.generate(currentQuestion.options.length, (index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: InkWell(
                  onTap: () => _answerQuestion(index),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _getButtonColor(
                        index,
                        currentQuestion.correctOptionIndex,
                      ),
                      border: Border.all(
                        color:
                            _isAnswered &&
                                index == currentQuestion.correctOptionIndex
                            ? Colors.green
                            : Colors.grey.shade300,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        // Círculo com a letra (A, B, C...)
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.grey.shade200,
                          child: Text(
                            String.fromCharCode(65 + index), // Gera A, B, C...
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Texto da opção
                        Expanded(
                          child: Text(
                            currentQuestion.options[index],
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        // Ícone de feedback (Check ou X)
                        if (_isAnswered &&
                            index == currentQuestion.correctOptionIndex)
                          const Icon(Icons.check_circle, color: Colors.green),
                        if (_isAnswered &&
                            index == _selectedAnswerIndex &&
                            index != currentQuestion.correctOptionIndex)
                          const Icon(Icons.cancel, color: Colors.red),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
