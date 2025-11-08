import 'package:flutter/material.dart';
import 'package:offside_outlet/widgets/left_drawer.dart';
import 'package:offside_outlet/widgets/product_card.dart';
import 'package:offside_outlet/screens/product_form.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key, required ColorScheme colorScheme}); 

  final String nama = "Amberley Vidya Putri";
  final String npm = "2406495533";
  final String kelas = "E";

  final List<ProductAction> items = [
    ProductAction("All Products", Icons.inventory_2, const Color(0xFF2563EB)), 
    ProductAction("My Products", Icons.person,     const Color(0xFF16A34A)),   
    ProductAction("Create Product", Icons.add,     const Color(0xFFDC2626)),   
  ];

  void _handleProductAction(BuildContext context, String actionName) {
    if (actionName == "Create Product") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProductFormPage(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text("You pressed the $actionName button")),
        );
    }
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
      drawer: const LeftDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InfoCard(title: "Name",  content: nama),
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
                      'Choose product action:',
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
                        onTap: () => _handleProductAction(context, p.name),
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
