class Producto {
  final String id;
  final String nombre;
  final double precio;

  Producto({required this.id, required this.nombre, required this.precio});
}

class ItemPedido {
  final Producto producto;
  final int cantidad;

  ItemPedido({required this.producto, required this.cantidad});

  double get subtotal => producto.precio * cantidad;
}

class Pedido {
  final String id;
  final String nombreCliente;
  final DateTime fecha;
  final List<ItemPedido> items;
  bool esEntregado;

  Pedido({
    required this.id,
    required this.nombreCliente,
    required this.fecha,
    required this.items,
    this.esEntregado = false,
  });

  double get total => items.fold(0, (sum, item) => sum + item.subtotal);
}