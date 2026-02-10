import 'package:flutter/material.dart';

// Etong parts yung final required part ng isang chatbot to function and for design
// ID  to store data, title ng chatbot..
// required sya kasi pag wala to di gagana ang chat bot
class Chatbot {
  final String id;
  final String title;
  final String icon;
  final Color color;
  final String prompt;

  Chatbot({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.prompt,
  });
}

