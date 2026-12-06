import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:warehouse_accounting_app/config/dependencies.dart';
import 'package:warehouse_accounting_app/routing/router.dart';
import 'package:warehouse_accounting_app/ui/core/themes/theme.dart';

void main() async {
  await initializeDateFormatting('ru_RU', null);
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
