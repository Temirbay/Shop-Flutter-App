import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:shop_flutter_app/domain/product/products_domain_export.dart';
import 'package:shop_flutter_app/routes/app_routes.gr.dart';

class HomeProductTile extends StatelessWidget {
  const HomeProductTile({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Padding(
        padding: EdgeInsets.only(left: 8),
        child: Row(
          children: [
            _productImage(product.images?.first),
            Padding(
              padding: EdgeInsets.only(left: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title ?? "",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Text(
                    "${product.price} KZT",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      onTap: () {
        AutoRouter.of(context).push(ProductRoute(name: product.title));
      },
    );
  }

  Widget _productImage(String? url) {
    return url != null
        ? Image.network(
            url,
            width: 80,
            height: 80,
            fit: BoxFit.cover,
            errorBuilder: (context, error, st) {
              return _productImagePlaceholder();
            },
          )
        : _productImagePlaceholder();
  }

  Widget _productImagePlaceholder() {
    return Center(
      child: Container(
        color: Colors.white70,
        width: 80,
        height: 80,
        child: Icon(Icons.shopping_cart),
      ),
    );
  }
}
