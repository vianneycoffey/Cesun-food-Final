import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/models/item_model.dart';
import '/providers/carrito_provider.dart';

class ItemProductoPage extends StatefulWidget {
  final ItemModel item;

  const ItemProductoPage({super.key, required this.item});

  @override
  State<ItemProductoPage> createState() => _ItemProductoPageState();
}

class _ItemProductoPageState extends State<ItemProductoPage> {
  int cantidadSeleccionada = 1;

  void incrementar() {
    setState(() {
      cantidadSeleccionada++;
    });
  }

  void decrementar() {
    if (cantidadSeleccionada > 1) {
      setState(() {
        cantidadSeleccionada--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final carritoProvider = Provider.of<CarritoProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
        backgroundColor: Colors.blue.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset(item.image, height: 180),
            const SizedBox(height: 16),
            Text(
              item.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '\$${item.precio.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20, color: Colors.green),
            ),
            const SizedBox(height: 12),
            if (item.descripcion != null)
              Text(
                item.descripcion,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: decrementar,
                  icon: const Icon(Icons.remove),
                  color: Colors.black,
                ),
                Container(
                  width: 40,
                  alignment: Alignment.center,
                  child: Text(
                    cantidadSeleccionada.toString(),
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
                IconButton(
                  onPressed: incrementar,
                  icon: const Icon(Icons.add),
                  color: Colors.black,
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  carritoProvider.agregarItem({
                    'id': item.title,
                    'nombre': item.title,
                    'precio': item.precio,
                    'cantidad': cantidadSeleccionada,
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '$cantidadSeleccionada ${item.title} agregado(s) al carrito',
                        style: const TextStyle(color: Colors.white),
                      ),
                      backgroundColor: Colors.black87,
                      duration: const Duration(seconds: 2),
                    ),
                  );

                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Agregar al carrito',
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
