import 'package:flutter/material.dart';
import '../models/models.dart';

class NegocioProvider extends ChangeNotifier {

  final List<Producto> _inventario = [
    Producto(id: '1', nombre: 'Costilla de Cerdo (lb)', precio: 3.50),
    Producto(id: '2', nombre: 'Lomo Fino (lb)', precio: 5.00),
    Producto(id: '3', nombre: 'Chorizo (paquete)', precio: 4.50),
    Producto(id: '4', nombre: 'Chuleta Ahumada (lb)', precio: 4.00),
  ];

  List<Producto> get inventario => _inventario;

  void agregarProducto(String nombre, double precio) {
    final nuevo = Producto(
      id: DateTime.now().toString(),
      nombre: nombre,
      precio: precio,
    );
    _inventario.add(nuevo);
    notifyListeners();
  }

  void eliminarProducto(String id) {
    _inventario.removeWhere((prod) => prod.id == id);
    notifyListeners();
  }

  final List<Pedido> _pedidos = [];

  List<Pedido> get pedidos => _pedidos;

  List<Pedido> get pedidosPendientes => _pedidos.where((p) => !p.esEntregado).toList();
  List<Pedido> get pedidosEntregados => _pedidos.where((p) => p.esEntregado).toList();

  void crearPedido(String cliente, List<ItemPedido> items) {
    final nuevoPedido = Pedido(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nombreCliente: cliente,
      fecha: DateTime.now(),
      items: items,
    );
    _pedidos.insert(0, nuevoPedido);
    notifyListeners();
  }

  void alternarEstadoPedido(String idPedido) {
    final index = _pedidos.indexWhere((p) => p.id == idPedido);
    if (index != -1) {
      _pedidos[index].esEntregado = !_pedidos[index].esEntregado;
      notifyListeners();
    }
  }
}