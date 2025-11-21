import 'package:flutter/material.dart';


// -------------------------------------------------------------
// 1. MODEL DATA (Disederhanakan untuk Stabilitas)
// -------------------------------------------------------------

class Category {
  final String name;
  final IconData icon;

  Category({required this.name, required this.icon});
}

class Product {
  final String name;
  final IconData icon;
  final double price;

  Product({
    required this.name,
    required this.icon,
    required this.price,
  });
}

// DATA KATEGORI STATIS (Tetap ada untuk halaman Home)
final List<Category> availableCategories = [
  Category(name: 'Makanan', icon: Icons.fastfood_rounded),
  Category(name: 'Minuman', icon: Icons.local_drink_rounded),
  Category(name: 'Elektronik', icon: Icons.devices_other_rounded),
];

// DATA PRODUK STATIS (Digunakan di ProductListScreen)
final List<Product> dummyProducts = [
  Product(name: 'Nasi Goreng', icon: Icons.rice_bowl, price: 25000),
  Product(name: 'Sate Ayam', icon: Icons.restaurant, price: 30000),
  Product(name: 'Kopi Susu', icon: Icons.coffee, price: 15000),
  Product(name: 'Air Mineral', icon: Icons.water_drop, price: 5000),
  Product(name: 'Smartphone', icon: Icons.smartphone, price: 4500000),
  Product(name: 'Headset Wireless', icon: Icons.headset, price: 350000),
  Product(name: 'Kulkas 2 Pintu', icon: Icons.kitchen, price: 3200000),
  Product(name: 'Teh Hangat', icon: Icons.local_cafe, price: 8000),
];

// -------------------------------------------------------------
// 2. MAIN APP
// -------------------------------------------------------------

void main() {
  runApp(const MyShopMiniApp());
}

class MyShopMiniApp extends StatelessWidget {
  const MyShopMiniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hosea™',
      theme: ThemeData(
        // Tema warna AppBar (blueGrey) dan warna Card (putih) tetap dipertahankan
        primarySwatch: Colors.blueGrey,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

// -------------------------------------------------------------
// 3. HOME SCREEN
// -------------------------------------------------------------

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MyShop Mini', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      
      body: Container(
        decoration: const BoxDecoration(
          // Menggunakan background gambar yang sudah Anda setel
          image: DecorationImage(
            image: AssetImage("assets/new.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pilih Kategori Belanja',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: availableCategories.map((category) {
                  return Expanded(child: CategoryCard(category: category));
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // Navigasi ke ProductListScreen statis
          Navigator.push(
            context,
            MaterialPageRoute(
              // category.name hanya sebagai judul, bukan filter
              builder: (_) => ProductListScreen(categoryName: category.name),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(category.icon, size: 40, color: Colors.blueGrey),
              const SizedBox(height: 8),
              Text(category.name, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// 4. PRODUCT LIST SCREEN (Hanya Baca Statis)
// -------------------------------------------------------------

// Diubah kembali menjadi StatelessWidget karena tidak perlu state (CRUD)
class ProductListScreen extends StatelessWidget { 
  final String categoryName;

  const ProductListScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Karena kita tidak bisa memfilter, kita tampilkan semua dummy data
    final products = dummyProducts; 

    return Scaffold(
      appBar: AppBar(
        // Judul disesuaikan dengan kategori yang diklik
        title: Text(categoryName), 
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        // Tombol ADD (CRUD) dihapus
      ),

      // BACKGROUND GAMBAR
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/new.png"),
            fit: BoxFit.cover,
          ),
        ),

        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) => 
            ProductGridItem(
              product: products[index], 
              // onLongPress (CRUD) dihapus
            ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// 5. GRID ITEM
// -------------------------------------------------------------

class ProductGridItem extends StatelessWidget {
  final Product product;
  // final VoidCallback? onLongPress; <--- Dihapus

  const ProductGridItem({
    super.key,
    required this.product,
    // this.onLongPress, <--- Dihapus
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onLongPress (CRUD) dihapus
      onLongPress: null, 
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Icon(product.icon, size: 60, color: Colors.blueGrey),
                const SizedBox(height: 10),
                Text(product.name, maxLines: 2, textAlign: TextAlign.center),
                const SizedBox(height: 6),
                Text(
                  "Rp ${product.price.toStringAsFixed(0)}",
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// 6. DETAIL SCREEN 
// -------------------------------------------------------------

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),

      // BACKGROUND GAMBAR
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/new.png"),
            fit: BoxFit.cover,
          ),
        ),

        child: Center(
          child: Card(
            elevation: 6,
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(product.icon, size: 100, color: Colors.blueGrey),
                  const SizedBox(height: 20),
                  Text(product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    "Rp ${product.price.toStringAsFixed(0)}",
                    style: const TextStyle(fontSize: 28, color: Colors.green),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}