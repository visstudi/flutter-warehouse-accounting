import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:warehouse_accounting_app/domain/models/user.dart';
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 10,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.person, size: 128, color: Colors.grey[700]),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vm.user!.name,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        vm.user!.role == UserRole.admin
                            ? 'Администратор'
                            : vm.user!.role == UserRole.worker
                            ? 'Работник'
                            : 'Пользователь',
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(15),
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    vm.logout();
                  },
                  child: Row(
                    spacing: 10,
                    children: [Icon(Icons.logout), const Text("Выйти")],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
