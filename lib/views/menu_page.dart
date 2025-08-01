import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/models/item_model.dart';
import '/components/item_card.dart';
import '/providers/carrito_provider.dart';
import '/pages/item_producto.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final List<ItemModel> sabritas = [
    ItemModel(title: "Sabritas Clásicas", image: "assets/sabritas.png", precio: 20.0),
    ItemModel(title: "Doritos", image: "assets/doritos.png", precio: 20.0),
    ItemModel(title: "Ruffles", image: "assets/ruffles.png", precio: 20.0),
    ItemModel(title: "Cheetos", image: "assets/cheetos.png", precio: 18.0),
  ];

  final List<ItemModel> refrescos = [
    ItemModel(title: "Coca-Cola", image: "assets/coca.png", precio: 20.0),
    ItemModel(title: "Pepsi", image: "assets/pepsi.png", precio: 18.0),
    ItemModel(title: "Fanta", image: "assets/fanta.png", precio: 18.0),
    ItemModel(title: "7 Up", image: "assets/7up.png", precio: 18.0),
  ];

  final List<ItemModel> galletas = [
    ItemModel(title: "Emperador Senzo", image: "assets/senzo.png", precio: 18.0),
    ItemModel(title: "Gamesa Maravillas", image: "assets/maravillas.png", precio: 20.0),
    ItemModel(title: "Gamesa Florentinas", image: "assets/florentinas.png", precio: 20.0),
    ItemModel(title: "Gamesa Barras de coco", image: "assets/bacoco.png", precio: 15.00),
  ];

  final List<ItemModel> comidas = [
    ItemModel(title: "Chilaquiles", image: "assets/chilaquiles.png", precio: 70.0),
    ItemModel(title: "Tacos de birria", image: "assets/tacosdebirria.png", precio: 25.0),
    ItemModel(title: "Burritos de asada", image: "assets/burritosdeasada.png", precio: 60.0),
    ItemModel(title: "Enchiladas", image: "assets/enchiladas.png", precio: 70.0),
    ItemModel(title: "Hamburguesa", image: "assets/hamburguesa.png", precio: 90.0),
  ];

  final TextEditingController _searchController = TextEditingController();
  String _searchText = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text.toLowerCase();
      });
    });
  }

  List<ItemModel> _filterList(List<ItemModel> items) {
    if (_searchText.isEmpty) return items;
    return items.where((item) => item.title.toLowerCase().contains(_searchText)).toList();
  }

  void agregarAlCarrito(ItemModel item, int cantidad) {
    final carritoProvider = Provider.of<CarritoProvider>(context, listen: false);

    carritoProvider.agregarItem({
      'id': item.title,
      'nombre': item.title,
      'precio': item.precio,
      'cantidad': cantidad,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$cantidad ${item.title} agregado(s) al carrito',
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
        backgroundColor: Colors.black,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        margin: const EdgeInsets.all(12),
        elevation: 6,
      ),
    );
  }

  Widget buildCategoria(String titulo, List<ItemModel> items) {
    final filteredItems = _filterList(items);
    if (filteredItems.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color.fromARGB(255, 41, 128, 226), width: 2),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
              ],
            ),
            child: Text(
              titulo,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 41, 128, 226),
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 320,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: filteredItems.length,
            itemBuilder: (context, index) {
              final item = filteredItems[index];
              return ItemCard(
                item: item,
                onAddToCart: (producto, cantidad) => agregarAlCarrito(producto, cantidad),
                onImageTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ItemProductoPage(item: item),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/cesunfondo.jpg',
                fit: BoxFit.cover,
              ),
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: _searchController,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Buscar productos...',
                        hintStyle: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                        prefixIcon: const Icon(Icons.search, color: Colors.blue),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Colors.blue, width: 2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Color.fromARGB(255, 3, 86, 180), width: 5),
                        ),
                      ),
                    ),
                  ),
                  buildCategoria("Sabritas", sabritas),
                  buildCategoria("Refrescos", refrescos),
                  buildCategoria("Galletas", galletas),
                  buildCategoria("Comidas", comidas),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

