import 'package:flutter/material.dart';

// Classe que representa um tipo de ladrilho
class Tile {
  final String id; // ID único do ladrilho
  final String name; // Nome do ladrilho
  final Color defaultColor; // Cor padrão do ladrilho
  final String imageUrl; // URL da imagem do ladrilho (usada como placeholder)

  Tile({
    required this.id,
    required this.name,
    required this.defaultColor,
    required this.imageUrl,
  });
}
