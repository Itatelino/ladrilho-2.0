import 'package:flutter/material.dart';
import 'package:ladrilhos_da_roca/models/tile.dart'; // Importa o modelo de ladrilho

// Provider para gerenciar o estado do pedido de ladrilhos
class TileOrderProvider extends ChangeNotifier {
  Tile? _selectedTile; // O ladrilho atualmente selecionado
  Color _currentColor =
      Colors.grey; // A cor atual do ladrilho (inicialmente cinza)
  double _tileWidth = 0.30; // Largura do ladrilho em metros (padrão 30cm)
  double _tileHeight = 0.30; // Altura do ladrilho em metros (padrão 30cm)
  double _totalAreaSqMeters =
      0.0; // Área total em metros quadrados que o usuário deseja cobrir
  int _calculatedQuantity = 0; // Quantidade de ladrilhos calculada

  // Getters para acessar as propriedades do estado
  Tile? get selectedTile => _selectedTile;
  Color get currentColor => _currentColor;
  double get tileWidth => _tileWidth;
  double get tileHeight => _tileHeight;
  double get totalAreaSqMeters => _totalAreaSqMeters;
  int get calculatedQuantity => _calculatedQuantity;

  // Seleciona um novo ladrilho e atualiza a cor para a cor padrão do novo ladrilho
  void selectTile(Tile tile) {
    _selectedTile = tile;
    _currentColor = tile
        .defaultColor; // Define a cor atual para a cor padrão do ladrilho selecionado
    notifyListeners(); // Notifica os ouvintes sobre a mudança de estado
  }

  // Atualiza a cor atual do ladrilho
  void updateColor(Color newColor) {
    _currentColor = newColor;
    notifyListeners(); // Notifica os ouvintes
  }

  // Atualiza as dimensões do ladrilho e recalcula a quantidade
  void updateDimensions(double width, double height) {
    _tileWidth = width;
    _tileHeight = height;
    _calculateQuantity(); // Recalcula a quantidade
    notifyListeners(); // Notifica os ouvintes
  }

  // Atualiza a área total em metros quadrados e recalcula a quantidade
  void updateTotalArea(double area) {
    _totalAreaSqMeters = area;
    _calculateQuantity(); // Recalcula a quantidade
    notifyListeners(); // Notifica os ouvintes
  }

  // Método privado para calcular a quantidade de ladrilhos necessária
  void _calculateQuantity() {
    if (_tileWidth > 0 && _tileHeight > 0 && _totalAreaSqMeters > 0) {
      final double tileArea =
          _tileWidth * _tileHeight; // Área de um único ladrilho
      // Calcula a quantidade arredondando para cima para garantir que a área seja coberta
      _calculatedQuantity = (_totalAreaSqMeters / tileArea).ceil();
    } else {
      _calculatedQuantity =
          0; // Se os valores não forem válidos, a quantidade é 0
    }
    // Não é necessário chamar notifyListeners aqui, pois _calculateQuantity é chamado por
    // updateDimensions ou updateTotalArea, que já chamam notifyListeners.
  }

  // Reseta todas as propriedades do pedido para seus valores iniciais
  void resetOrder() {
    _selectedTile = null;
    _currentColor = Colors.grey;
    _tileWidth = 0.30;
    _tileHeight = 0.30;
    _totalAreaSqMeters = 0.0;
    _calculatedQuantity = 0;
    notifyListeners(); // Notifica os ouvintes
  }
}
