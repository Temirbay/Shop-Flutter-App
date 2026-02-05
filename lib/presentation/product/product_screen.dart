import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

@RoutePage()
class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, required this.name});

  final String? name;

  @override
  State<StatefulWidget> createState() => ProductScreenState(name: name);
}

class ProductScreenState extends State<ProductScreen> {

  final String? name;

  ProductScreenState({required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(name ?? ""),
      ),
    );
  }
}

@Preview(name: "Product Screen")
Widget productScreenPreview() {
  return const MaterialApp(
    home: ProductScreen(name: 'Test',),
  );
}