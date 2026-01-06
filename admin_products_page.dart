import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'add_product.dart';
import 'config.dart';


class AdminProductsPage extends StatefulWidget {
  @override
  State<AdminProductsPage> createState() => _AdminProductsPageState();
}

class _AdminProductsPageState extends State<AdminProductsPage> {
  List products = [];

  Future<void> fetchProducts() async {
    final response = await http.get(
      Uri.parse("${Config.baseUrl}/products"),
    );

    if (response.statusCode == 200) {
      setState(() {
        products = jsonDecode(response.body);
      });
    }
  }

  Future<void> deleteProduct(String id) async {
  await http.delete(
    Uri.parse("${Config.baseUrl}/products/$id"),
  );
  fetchProducts(); // refresh list
}

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin - Products"),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddProductPage()),
          );
          fetchProducts(); // refresh after add
        },
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            child: ListTile(
              title: Text(product['name']),
              subtitle: Text("₹ ${product['price']}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  deleteProduct(product['_id']);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
