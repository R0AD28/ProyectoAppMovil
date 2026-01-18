import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/negocio_provider.dart';
import 'crear_pedido_screen.dart';

class PedidosScreen extends StatelessWidget {
  const PedidosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NegocioProvider>(context);
    final listaPedidos = provider.pedidos;

    return Scaffold(
      body: listaPedidos.isEmpty
          ? const Center(child: Text("No hay pedidos registrados"))
          : ListView.builder(
              itemCount: listaPedidos.length,
              itemBuilder: (context, index) {
                final pedido = listaPedidos[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  color: pedido.esEntregado ? Colors.green[50] : Colors.white,
                  child: ExpansionTile(
                    leading: Icon(
                      pedido.esEntregado ? Icons.check_circle : Icons.timer,
                      color: pedido.esEntregado ? Colors.green : Colors.orange,
                      size: 30,
                    ),
                    title: Text(pedido.nombreCliente, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("Total: \$${pedido.total.toStringAsFixed(2)}"),
                    children: [
                      ...pedido.items.map((item) => ListTile(
                        dense: true,
                        title: Text(item.producto.nombre),
                        trailing: Text("x${item.cantidad}"),
                      )),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton.icon(
                          onPressed: () => provider.alternarEstadoPedido(pedido.id),
                          icon: const Icon(Icons.swap_horiz),
                          label: Text(pedido.esEntregado ? "Marcar como Pendiente" : "Marcar como Entregado"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: pedido.esEntregado ? Colors.orange : Colors.green,
                            foregroundColor: Colors.white
                          ),
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CrearPedidoScreen()),
          );
        },
        label: const Text("Nuevo Pedido"),
        icon: const Icon(Icons.add_shopping_cart),
      ),
    );
  }
}