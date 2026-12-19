import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:warehouse_accounting_app/routing/routes.dart';
import 'package:warehouse_accounting_app/ui/products/view_models/products_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/products/widgets/product_tile.dart';

class ProductsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ProductsViewModel>();

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[200],
        title: const Text('Каталог оборудования'),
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

                if (vm.products.isEmpty) {
                  return CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 10,
                            children: [
                              Icon(
                                Icons.playlist_remove_outlined,
                                color: Colors.grey[600],
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey[600]),
                                'В каталоге отсутствуют записи.\n'
                                'Потяните сверху, чтобы обновить каталог, или добавьте новую запись',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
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
