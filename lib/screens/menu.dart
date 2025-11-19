import 'package:flutter/material.dart';
import 'package:offside_outlet/widgets/left_drawer.dart';
import 'package:offside_outlet/widgets/product_card.dart';
import 'package:offside_outlet/screens/product_form.dart';
import 'package:offside_outlet/screens/product_entry_list.dart';
import 'package:provider/provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:offside_outlet/screens/login.dart';

class MyHomePage extends StatelessWidget {
  MyHomePage({super.key, required ColorScheme colorScheme}); 

  final String nama = "Amberley Vidya Putri";
  final String npm = "2406495533";
  final String kelas = "E";

  final List<ProductAction> items = [
    ProductAction("All Products", Icons.inventory_2, Colors.blue.shade600), 
    ProductAction("My Products", Icons.person, Colors.green.shade600),   
    ProductAction("Create Product", Icons.add, Colors.red.shade600),
    ProductAction("Logout", Icons.logout, Colors.orange.shade600),
  ];

  Future<void> _handleProductAction(BuildContext context, String actionName) async {
    final request = context.read<CookieRequest>();
    
    if (actionName == "Create Product") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProductFormPage(),
        ),
      );
    } else if (actionName == "All Products") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProductEntryListPage(),
        ),
      );
    } else if (actionName == "Logout") {
      // TODO: Replace the URL with your app's URL and don't forget to add a trailing slash (/)!
      // To connect Android emulator with Django on localhost, use URL http://10.0.2.2/
      // If you using chrome, use URL http://localhost:8000
      
      final response = await request.logout(
          "http://localhost:8000/auth/logout/");
      String message = response["message"];
      if (context.mounted) {
          if (response['status']) {
              String uname = response["username"];
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text("$message See you again, $uname."),
              ));
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
              );
          } else {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(message),
                  ),
              );
          }
      }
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
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
        title: const Text(
          'Offside Outlet',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      drawer: const LeftDrawer(),
      body: SingleChildScrollView(
        child: Padding(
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
                    primary: false,
                    padding: const EdgeInsets.all(20),
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    children: items.map((p) {
                      return ProductCard(
                        action: p,
                        onTap: (ctx) => _handleProductAction(ctx, p.name),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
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
