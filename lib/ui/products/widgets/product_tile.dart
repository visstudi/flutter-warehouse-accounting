import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';

class ProductTile extends StatelessWidget {
  const new({super.key, required this._product, required this.onTap});

  final Product _product;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.grey[300],
        ),
        height: 100,
        child: Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Row(
            spacing: 10,
            children: [
              Hero(
                tag: 'product-${_product.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: _product.imageUrl != null
                        ? Image.file(File(_product.imageUrl!))
                        : Image.asset('lib/images/placeholder.png'),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 10,
                      children: [
                        Text(
                          _product.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        CircleAvatar(
                          radius: 5,
                          backgroundColor: _product.status == ProductStatus.free
                              ? Colors.green
                              : Colors.red,
                        ),
                      ],
                    ),
                    Text(
                      _product.description ?? '',
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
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
