import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_app1/domain/models/product.dart';
import 'package:sandbox_app1/ui/products/view_models/products_detail_viewmodel.dart';

class ProductsDetailScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Consumer<ProductsDetailViewModel>(
          builder: (context, vm, child) {
            final product = vm.product;

            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 20,
              children: [
                SafeArea(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product?.name ?? '',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      // TODO: Add QR code button functionality
                      // IconButton(
                      //   onPressed: () => {},
                      //   icon: Icon(Icons.qr_code),
                      // ),
                    ],
                  ),
                ),

                AspectRatio(
                  aspectRatio: 1,
                  child: Image.asset(
                    product?.imageUrl ?? 'lib/images/placeholder.png',
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Статус:",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: product?.status == ProductStatus.free
                            ? Colors.green
                            : Colors.red,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 10,
                        ),
                        child: Text(
                          product?.status == ProductStatus.free
                              ? "Свободен"
                              : "Занят",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                Expanded(
                  child: Text(
                    product?.description ?? '',
                    overflow: TextOverflow.clip,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
