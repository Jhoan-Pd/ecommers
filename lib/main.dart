import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int cartCount = 0;

  void addToCart() {
    setState(() {
      cartCount++;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Producto agregado al carrito"),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "PHLOX",
          style: TextStyle(
              color: Colors.red, fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        actions: [
          Stack(
            children: [
              const Padding(
                padding: EdgeInsets.only(right: 20),
                child: Icon(Icons.shopping_cart_outlined, color: Colors.black),
              ),
              if (cartCount > 0)
                Positioned(
                  right: 15,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cartCount.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                )
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ProductCard(
              imagePath: "lib/assets/imagenes/audifonos.jpeg",
              title: "Wireless Headphones",
              shortDescription: "High quality sound with deep bass.",
              fullDescription:
                  "These wireless headphones provide crystal clear audio, deep bass, noise cancellation and 20 hours battery life. Perfect for music lovers.",
              onAdd: addToCart,
            ),
            ProductCard(
              imagePath: "lib/assets/imagenes/laptop.jpeg",
              title: "Gaming Laptop",
              shortDescription: "Powerful performance for gamers.",
              fullDescription:
                  "High-end gaming laptop with RTX graphics, 16GB RAM, SSD storage and ultra fast processor for smooth gameplay.",
              onAdd: addToCart,
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  final String imagePath;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final VoidCallback onAdd;

  const ProductCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.onAdd,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFavorite = false;
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Center(
                child: Image.asset(
                  widget.imagePath,
                  height: 150,
                ),
              ),
              Positioned(
                right: 0,
                child: IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                ),
              )
            ],
          ),
          const SizedBox(height: 10),
          Text(
            widget.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            isExpanded ? widget.fullDescription : widget.shortDescription,
            style: const TextStyle(color: Colors.black54, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Text(
                  isExpanded ? "Show less" : "Read more",
                  style: const TextStyle(color: Colors.red),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: widget.onAdd,
                child: const Text("Add to Cart"),
              )
            ],
          )
        ],
      ),
    );
  }
}
