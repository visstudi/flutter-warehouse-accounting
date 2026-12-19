import 'dart:io';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';
import 'package:warehouse_accounting_app/ui/products/view_models/products_detail_viewmodel.dart';

class ProductsDetailScreen extends StatelessWidget {
  const new({super.key});

  Future<void> _showQrDialog(
    BuildContext context,
    Product product, {
    double frameFraction = 0.7,
  }) async {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.grey[200],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 10,
            children: [
              Text(textAlign: TextAlign.center, product.id),
              SizedBox(
                width: MediaQuery.sizeOf(context).shortestSide * frameFraction,
                child: QrImageView(
                  data: product.id,
                  version: QrVersions.auto,
                  backgroundColor: Colors.grey[200]!,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductsDetailViewModel>();

    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final product = vm.product!;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        title: Text(product.name),
        actions: [
          IconButton(
            icon: Icon(Icons.qr_code),
            onPressed: () => _showQrDialog(context, product),
          ),
        ],
      ),
      body: Consumer<ProductsDetailViewModel>(
        builder: (context, vm, child) {
          return RefreshIndicator(
            onRefresh: () async {
              vm.load();
            },
            child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(
                parent: ClampingScrollPhysics(),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 20,
                  children: [
                    SafeArea(
                      child: Text(
                        product.name,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    Hero(
                      tag: 'product-${product.id}',
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: product.imageUrl != null
                            ? Image.file(File(product.imageUrl!))
                            : Image.asset('lib/images/placeholder.png'),
                      ),
                    ),

                    _statusRow(vm, product),

                    Text(
                      product.description ?? '',
                      overflow: TextOverflow.clip,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _statusRow(ProductsDetailViewModel vm, Product product) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 10,
          children: [
            Text("Статус:", style: TextStyle(fontWeight: FontWeight.w500)),
            Container(
              decoration: BoxDecoration(
                color: product.status == ProductStatus.free
                    ? Colors.green
                    : Colors.red,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                child: Text(
                  product.status == ProductStatus.free ? "Свободен" : "Занят",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            if (product.status == ProductStatus.taken)
              Tooltip(
                textAlign: TextAlign.center,
                message:
                    'Последний раз был взят\n'
                    '${product.takenByName} '
                    '${DateFormat.yMMMMd('ru_RU').format(product.takenAt!.toLocal())} '
                    'в ${DateFormat.Hm('ru_RU').format(product.takenAt!.toLocal())}',
                triggerMode: TooltipTriggerMode.tap,
                showDuration: Duration(days: 1),
                child: Icon(Icons.help_outline),
              ),
          ],
        ),

        if (vm.canChangeStatus)
          FilledButton(
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            ),
            onPressed: () {
              vm.toggleStatus();
            },
            child: Text(
              product.status == ProductStatus.free ? "Взять" : "Вернуть",
            ),
          ),
      ],
    );
  }
}
