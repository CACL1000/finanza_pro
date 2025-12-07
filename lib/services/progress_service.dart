import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  static const String _storageKey = 'completed_modules';

  // Salva o ID do módulo como concluído
  Future<void> markModuleAsCompleted(String moduleId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> completed = await getCompletedModules();
    
    if (!completed.contains(moduleId)) {
      completed.add(moduleId);
      await prefs.setStringList(_storageKey, completed);
    }
  }

  // Recupera a lista de módulos concluídos
  Future<List<String>> getCompletedModules() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_storageKey) ?? [];
  }

  // Limpa o progresso (opcional, para testes)
  Future<void> clearProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}