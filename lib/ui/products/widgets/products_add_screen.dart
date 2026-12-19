import 'package:firebase_data_connect/firebase_data_connect.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:warehouse_accounting_app/domain/models/product.dart';
import 'package:warehouse_accounting_app/ui/products/view_models/products_add_viewmodel.dart';
import 'package:path_provider/path_provider.dart';

const Map<ProductStatus, String> productStatusLabels = {
  ProductStatus.free: "Свободен",
  ProductStatus.taken: "Занят",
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

  final ImagePicker _picker = ImagePicker();
  XFile? _pickedFile;

  Set<ProductStatus> _productStatus = {ProductStatus.free};

  static const double _fadeHeight = 20;

  Future<void> _pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(
      source: source,
      maxWidth: 1080,
      imageQuality: 85,
    );

    if (image != null) {
      setState(() => _pickedFile = image);
    }

    final directory = await getApplicationDocumentsDirectory();
    await _pickedFile!.saveTo('${directory.path}/${_pickedFile!.name}');
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;
      final description = _descriptionController.text;
      final status = _productStatus.first;

      final vm = context.read<ProductsAddViewModel>();

      final directory = await getApplicationDocumentsDirectory();

      try {
        await vm.addProduct(
          name: name,
          description: description,
          imageUrl: _pickedFile != null
              ? '${directory.path}/${_pickedFile!.name}'
              : null,
          status: status,
        );
      } on DataConnectError {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Ошибка добавления: проверьте уникальность названия"),
            duration: Duration(seconds: 2),
            persist: false,
          ),
        );
        return;
      }

      _nameController.clear();
      _descriptionController.clear();

      if (vm.id != null) {
        if (!mounted) return;
        context.pop();
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Предмет успешно добавлен"),
            duration: Duration(seconds: 2),
            persist: false,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[200],
        title: Text("Добавление предмета"),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (Rect bounds) {
                  final start = ((bounds.height - _fadeHeight) / bounds.height)
                      .clamp(0.0, 1.0);
                  return LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: const [
                      Colors.black,
                      Colors.black,
                      Colors.transparent,
                    ],
                    stops: [0.0, start, 1.0],
                  ).createShader(bounds);
                },
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: _fadeHeight),
                    child: _form(),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FilledButton(
                    onPressed: () => context.pop(),
                    child: Text("Назад"),
                  ),
                  FilledButton(onPressed: _submitForm, child: Text("Добавить")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _form() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Form(
        key: _formKey,
        child: Column(
          spacing: 10,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text(
                  "Название:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                TextFormField(
                  validator: (value) {
                    if (value == null || value == "") {
                      return "Введите название";
                    }
                    return null;
                  },
                  controller: _nameController,
                  decoration: InputDecoration(
                    hint: Text("Название предмета"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                Text(
                  "Описание:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(
                    hint: Text("Описание предмета"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  maxLines: 10,
                  minLines: 10,
                ),
              ],
            ),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 10,
              children: [
                Text(
                  "Статус:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                SegmentedButton(
                  style: SegmentedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.black,
                    selectedBackgroundColor:
                        (_productStatus.first == ProductStatus.free)
                        ? Colors.green
                        : Colors.red,
                    selectedForegroundColor: Colors.white,
                  ),
                  showSelectedIcon: false,
                  selected: _productStatus,
                  onSelectionChanged: (Set<ProductStatus> newStatus) {
                    setState(() {
                      _productStatus = {newStatus.first};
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

            Row(
              spacing: 10,
              children: [
                Text(
                  "Картинка:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                IconButton(
                  onPressed: () => _pickImage(ImageSource.camera),
                  icon: Icon(Icons.camera_alt_outlined),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
