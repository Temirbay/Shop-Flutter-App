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
            product.images?.first != null
                ? Image.network(
                    product.images!.first,
                    width: 80,
                    height: 80,
                    fit: BoxFit.fill,
                  )
                : Icon(Icons.error),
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
}
