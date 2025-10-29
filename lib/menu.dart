import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key, required ColorScheme colorScheme}); 

  final String nama = "Amberley Vidya Putri";
  final String npm = "2406495533";
  final String kelas = "E";

  // 🔽 GANTI: items versi “Products” + warna khusus masing-masing
  final List<ProductAction> items = [
    ProductAction("All Products", Icons.inventory_2, const Color(0xFF2563EB)), 
    ProductAction("My Products", Icons.person,     const Color(0xFF16A34A)),   
    ProductAction("Create Product", Icons.add,     const Color(0xFFDC2626)),   
  ];

  void _snack(BuildContext ctx, String msg) {
    ScaffoldMessenger.of(ctx)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(59, 130, 246, 1),
        foregroundColor: Colors.white,
        title: const Text(
          'Offside Outlet',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InfoCard(title: "Nama",  content: nama),
                InfoCard(title: "NPM",   content: npm),
                InfoCard(title: "Class", content: kelas),
              ],
            ),

            const SizedBox(height: 16.0),

            Center(
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 16.0),
                    child: Text(
                      'Pilih aksi produk:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
                    ),
                  ),

                  GridView.count(
                    primary: true,
                    padding: const EdgeInsets.all(20),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    children: items.map((p) {
                      return ProductCard(
                        action: p,
                        onTap: () => _snack(
                          context,
                          'Kamu telah menekan tombol ${p.name}',
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final String title;
  final String content;
  const InfoCard({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2.0,
      child: Container(
        width: MediaQuery.of(context).size.width / 3.5,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8.0),
            Text(content),
          ],
        ),
      ),
    );
  }
}

class ProductAction {
  final String name;
  final IconData icon;
  final Color color;
  ProductAction(this.name, this.icon, this.color);
}

/// card action with color
class ProductCard extends StatelessWidget {
  final ProductAction action;
  final VoidCallback onTap;
  const ProductCard({super.key, required this.action, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));

    return Card(
      color: action.color, 
      elevation: 1,
      shape: shape,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(action.icon, color: Colors.white),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  action.name,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}