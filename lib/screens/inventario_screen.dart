import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/negocio_provider.dart';

class InventarioScreen extends StatelessWidget {
  const InventarioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NegocioProvider>(context);
    final lista = provider.inventario;

    return Scaffold(
      body: lista.isEmpty
          ? const Center(child: Text("No hay productos en inventario"))
          : ListView.builder(
              itemCount: lista.length,
              itemBuilder: (context, index) {
                final producto = lista[index];
                return ListTile(
                  leading: CircleAvatar(child: Text(producto.nombre[0])),
                  title: Text(producto.nombre),
                  subtitle: Text("\$${producto.precio.toStringAsFixed(2)}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.grey),
                    onPressed: () => provider.eliminarProducto(producto.id),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarDialogoNuevoProducto(context, provider),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _mostrarDialogoNuevoProducto(BuildContext context, NegocioProvider provider) {
    final nombreCtrl = TextEditingController();
    final precioCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Nuevo Producto"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nombreCtrl,
              decoration: const InputDecoration(labelText: "Nombre del producto"),
            ),
            TextField(
              controller: precioCtrl,
              decoration: const InputDecoration(labelText: "Precio"),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          ElevatedButton(
            onPressed: () {
              if (nombreCtrl.text.isNotEmpty && precioCtrl.text.isNotEmpty) {
                provider.agregarProducto(
                  nombreCtrl.text,
                  double.tryParse(precioCtrl.text) ?? 0.0,
                );
                Navigator.pop(context);
              }
            },
            child: const Text("Guardar"),
          )
        ],
      ),
    );
  }
}