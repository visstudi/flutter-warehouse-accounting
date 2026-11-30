import 'package:material_ui/material_ui.dart';

class ScannerScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[200],
        title: const Text('Сканирование QR-кода'),
      ),
      body: SafeArea(child: Placeholder()),
    );
  }
}
