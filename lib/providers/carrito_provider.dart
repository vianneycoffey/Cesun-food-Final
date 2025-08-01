// lib/providers/carrito_provider.dart

import 'package:flutter/material.dart';

class CarritoProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => _items;

  double get total => _items.fold(
      0, (sum, item) => sum + (item['precio'] * item['cantidad']));

void agregarItem(Map<String, dynamic> item) {
  final index = _items.indexWhere((i) => i['id'] == item['id']);
  if (index >= 0) {
    _items[index]['cantidad'] += item['cantidad'];
  } else {
    _items.add({...item}); // Ya incluye la cantidad desde ItemCard
  }
  notifyListeners();
}


  void limpiarCarrito() {
    _items.clear();
    notifyListeners();
  }
}

