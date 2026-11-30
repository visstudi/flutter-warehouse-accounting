import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sandbox_app1/config/dependencies.dart';
import 'package:sandbox_app1/routing/router.dart';
import 'package:sandbox_app1/ui/core/themes/theme.dart';

void main() {
  runApp(MultiProvider(providers: providers, child: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: createRouter(context.read()),
      theme: AppTheme.theme,
    );
  }
}
