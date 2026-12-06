import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:warehouse_accounting_app/ui/profile/view_models/profile_viewmodel.dart';

class ProfileScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ProfileViewModel>();

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[200],
        title: const Text('Профиль'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            spacing: 10,
            children: [
              Text(vm.user?.name ?? "null"),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  vm.logout();
                },
                child: Row(
                  spacing: 10,
                  children: [Icon(Icons.logout), const Text("Выйти")],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
