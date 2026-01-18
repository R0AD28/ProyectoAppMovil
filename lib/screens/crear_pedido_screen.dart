import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/negocio_provider.dart';
import '../models/models.dart';

class CrearPedidoScreen extends StatefulWidget {
  const CrearPedidoScreen({super.key});

  @override
  State<CrearPedidoScreen> createState() => _CrearPedidoScreenState();
}

class _CrearPedidoScreenState extends State<CrearPedidoScreen> {
  final _clienteController = TextEditingController();
  final Map<String, int> _carrito = {};

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NegocioProvider>(context);
    final productos = provider.inventario;

    double totalEstimado = 0;
    _carrito.forEach((id, cantidad) {
      final prod = productos.firstWhere((p) => p.id == id);
      totalEstimado += prod.precio * cantidad;
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Nuevo Pedido")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _clienteController,
              decoration: const InputDecoration(
                labelText: "Nombre del Cliente / Restaurante",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft, 
              child: Text("Seleccione productos:", style: TextStyle(fontWeight: FontWeight.bold))
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final prod = productos[index];
                final cantidad = _carrito[prod.id] ?? 0;
                
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    title: Text(prod.nombre),
                    subtitle: Text("\$${prod.precio.toStringAsFixed(2)}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: cantidad > 0 
                            ? () => setState(() => _carrito[prod.id] = cantidad - 1)
                            : null,
                        ),
                        Text(cantidad.toString(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.add_circle, color: Colors.blue),
                          onPressed: () => setState(() => _carrito[prod.id] = cantidad + 1),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total: \$${totalEstimado.toStringAsFixed(2)}", 
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ElevatedButton(
                  onPressed: () {
                    if (_clienteController.text.isEmpty) return;
                    
                    List<ItemPedido> itemsFinales = [];
                    _carrito.forEach((id, cant) {
                      if (cant > 0) {
                        final prod = productos.firstWhere((p) => p.id == id);
                        itemsFinales.add(ItemPedido(producto: prod, cantidad: cant));
                      }
                    });

                    if (itemsFinales.isEmpty) return;

                    provider.crearPedido(_clienteController.text, itemsFinales);
                    Navigator.pop(context); // Regresar
                  },
                  child: const Text("CONFIRMAR"),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}