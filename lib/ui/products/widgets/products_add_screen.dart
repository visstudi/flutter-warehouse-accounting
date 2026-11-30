import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_app1/domain/models/product.dart';
import 'package:sandbox_app1/ui/products/view_models/products_add_viewmodel.dart';

const Map<ProductStatus, String> productStatusLabels = {
  ProductStatus.free: "Свободен",
  ProductStatus.occupied: "Занят",
};

class ProductsAddScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ProductsAddScreen> createState() => _ProductsAddScreenState();
}

class _ProductsAddScreenState extends State<ProductsAddScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  Set<ProductStatus> productStatus = {ProductStatus.free};

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;
      final description = _descriptionController.text;
      final status = productStatus.first;

      final vm = context.read<ProductsAddViewModel>();

      vm.addProduct(
        name: name,
        description: description,
        imageUrl: "lib/images/placeholder.png",
        status: status,
      );

      _nameController.clear();
      _descriptionController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[200],
        title: Text(
          "Добавление товара",
          // style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        spacing: 20,
                        children: [
                          // Name field
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 10,
                            children: [
                              Text(
                                "Название товара:",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              TextFormField(
                                validator: (value) {
                                  if (value == null || value == "") {
                                    return "Введите название товара";
                                  }
                                  return null;
                                },
                                controller: _nameController,
                                decoration: InputDecoration(
                                  hint: Text("Название товара"),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Description field
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 10,
                            children: [
                              Text(
                                "Описание товара:",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              TextFormField(
                                controller: _descriptionController,
                                decoration: InputDecoration(
                                  hint: Text("Описание товара"),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                maxLines: 10,
                                minLines: 10,
                              ),
                            ],
                          ),

                          // Goods status
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            spacing: 10,
                            children: [
                              Text(
                                "Статус:",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SegmentedButton(
                                style: SegmentedButton.styleFrom(
                                  backgroundColor: Colors.grey[200],
                                  foregroundColor: Colors.black,
                                  selectedBackgroundColor:
                                      (productStatus.first ==
                                          ProductStatus.free)
                                      ? Colors.green
                                      : Colors.red,
                                  selectedForegroundColor: Colors.white,
                                ),
                                showSelectedIcon: false,
                                selected: productStatus,
                                onSelectionChanged:
                                    (Set<ProductStatus> newStatus) {
                                      setState(() {
                                        productStatus = {newStatus.first};
                                      });
                                    },
                                segments: productStatusLabels.entries
                                    .map<ButtonSegment<ProductStatus>>(
                                      (entry) => ButtonSegment<ProductStatus>(
                                        value: entry.key,
                                        label: Text(entry.value),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FilledButton(
                    onPressed: () => context.pop(),
                    child: Text("Назад"),
                  ),
                  // FilledButton(
                  //   onPressed: () {
                  //     if (_saveForm()) {
                  //       QRDialog.showQRDialog(
                  //         context,
                  //         _goodsName,
                  //         _goodsDescription,
                  //       );
                  //     }
                  //   },
                  //   child: Icon(Icons.qr_code),
                  // ),
                  FilledButton(onPressed: _submitForm, child: Text("Добавить")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
