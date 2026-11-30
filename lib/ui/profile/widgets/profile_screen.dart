import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_app1/ui/profile/view_models/profile_viewmodel.dart';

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
      body: SafeArea(child: Placeholder()),
    );
  }
}
