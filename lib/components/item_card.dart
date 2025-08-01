import 'package:flutter/material.dart';
import '/models/item_model.dart';

class ItemCard extends StatefulWidget {
  final ItemModel item;
  final void Function(ItemModel, int) onAddToCart;
  final VoidCallback? onImageTap; // callback opcional para click en imagen

  const ItemCard({
    super.key,
    required this.item,
    required this.onAddToCart,
    this.onImageTap,
  });

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  void increment() {
    setState(() {
      widget.item.quantity++;
    });
  }

  void decrement() {
    setState(() {
      if (widget.item.quantity > 0) widget.item.quantity--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: widget.onImageTap,
              child: Image.asset(widget.item.image, height: 100),
            ),
            const SizedBox(height: 1),
            Text(
              widget.item.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              '\$${widget.item.precio}',
              style: const TextStyle(color: Colors.green, fontSize: 16),
            ),
            const SizedBox(height: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: decrement,
                  icon: const Icon(Icons.remove, color: Colors.black),
                ),
                Text(
                  '${widget.item.quantity}',
                  style: const TextStyle(fontSize: 18),
                ),
                IconButton(
                  onPressed: increment,
                  icon: const Icon(Icons.add, color: Colors.black),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // botón azul
              ),
              onPressed: widget.item.quantity > 0
                  ? () {
                      widget.onAddToCart(widget.item, widget.item.quantity);
                      setState(() {
                        widget.item.quantity = 0;
                      });
                    }
                  : null,
              child: Text(
                'Agregar al carrito',
                style: const TextStyle(color: Colors.white), // texto blanco
              ),
            ),
          ],
        ),
      ),
    );
  }
}


