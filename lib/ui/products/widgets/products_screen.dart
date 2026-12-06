import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:warehouse_accounting_app/routing/routes.dart';
import 'package:warehouse_accounting_app/ui/products/view_models/products_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/products/widgets/pruduct_tile.dart';

class ProductsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ProductsViewModel>();

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[200],
        title: const Text('Список товаров'),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () {
              context.push(Routes.productScan);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            vm.loadProducts();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Consumer<ProductsViewModel>(
              builder: (context, vm, child) {
                if (vm.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                return ListView.separated(
                  physics: AlwaysScrollableScrollPhysics(
                    parent: ClampingScrollPhysics(),
                  ),
                  itemCount: vm.products.length,
                  itemBuilder: (context, index) {
                    final product = vm.products[index];
                    return ProductTile(
                      product: product,
                      onTap: () => context.pushNamed(
                        Routes.productDetailsName,
                        pathParameters: {'id': product.id},
                        queryParameters: {'canChangeStatus': 'false'},
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 10),
                );
              },
            ),
          ),
        ),
      ),
      floatingActionButton: vm.canAddProduct
          ? FloatingActionButton(
              child: Icon(Icons.add),
              onPressed: () => context.pushNamed(Routes.productAddName),
            )
          : null,
    );
  }
}
