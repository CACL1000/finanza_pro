import 'package:flutter/material.dart';

class Question {
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;

  Question({
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
  });
}

class Lesson {
  final String title;
  final String content;
  final String? imageUrl;

  Lesson({
    required this.title,
    required this.content,
    this.imageUrl,
  });
}

class Module {
  final String id;
  final String title;
  final String description;
  final IconData icon; // <--- Nuevo campo para el icono
  final List<Lesson> lessons;
  final List<Question> quiz;

  Module({
    required this.id,
    required this.title,
    required this.description,
    required this.icon, // <--- Requerido
    required this.lessons,
    required this.quiz,
  });
}