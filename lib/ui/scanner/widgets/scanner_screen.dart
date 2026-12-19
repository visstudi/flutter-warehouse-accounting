import 'dart:ffi' hide Size;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:warehouse_accounting_app/routing/routes.dart';
import 'package:warehouse_accounting_app/ui/scanner/viewmodels/scanner_viewmodel.dart';
import 'package:warehouse_accounting_app/ui/scanner/widgets/scanner_overlay_painter.dart';

class ScannerScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  late final AppLifecycleListener _lifecycleListener;
  late final MobileScannerController _scannerController;

  PermissionStatus? _status;
  String? _lastScannedCode;
  bool _torchFlag = false;

  bool _isSnackBarVisible = false;

  Future<void> _refreshPermissionStatus() async {
    final status = await Permission.camera.status;
    if (!mounted) return;
    if (_status == PermissionStatus.permanentlyDenied && status.isDenied) {
      return;
    }
    setState(() => _status = status);
  }

  Future<void> _requestPermission() async {
    final status = await Permission.camera.request();
    if (!mounted) return;
    setState(() => _status = status);
  }

  Future<void> _showSwipeableSnackBar(
    String message,
    String? actionLabel,
    VoidCallback? onAction,
  ) async {
    if (_isSnackBarVisible) return;

    _isSnackBarVisible = true;

    final controller = ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        action: actionLabel != null && onAction != null
            ? SnackBarAction(label: actionLabel, onPressed: onAction)
            : null,
        duration: const Duration(seconds: 3),
        persist: false,
      ),
    );

    final reason = await controller.closed.then((_) {
      if (mounted) {
        _isSnackBarVisible = false;
      }
    });

    if (reason == SnackBarClosedReason.swipe ||
        reason == SnackBarClosedReason.timeout) {
      _lastScannedCode = null;
    }
  }

  Future<void> _onDetect(
    BarcodeCapture capture,
    BuildContext context,
    ScannerViewModel vm,
  ) async {
    for (final barcode in capture.barcodes) {
      final String? rawValue = barcode.rawValue;

      if (rawValue != null) {
        // UUIDv4 regex
        if (RegExp(
          r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
        ).hasMatch(rawValue)) {
          if (rawValue == _lastScannedCode) return;
          _lastScannedCode = rawValue;

          await vm.findProduct(rawValue);

          if (!context.mounted) return;

          if (vm.productFound) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            context.pushNamed(
              Routes.productDetailsName,
              pathParameters: {'id': rawValue},
              queryParameters: {'canChangeStatus': 'true'},
            );
          } else {
            await _showSwipeableSnackBar(
              "Предмет не найден",
              vm.canAddProduct ? "Добавить" : null,
              () => context.pushNamed(
                Routes.productAddName,
                queryParameters: {'id': rawValue},
              ),
            );
          }
        } else {
          _showSwipeableSnackBar("QR-код не соответствует формату", null, null);
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onResume: _refreshPermissionStatus,
    );
    _scannerController = MobileScannerController();
    _refreshPermissionStatus();
  }

  @override
  void dispose() {
    _scannerController.dispose();
    _lifecycleListener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[200],
        title: const Text('Сканирование QR-кода'),
      ),
      body: SafeArea(child: _content()),
    );
  }

  Widget _content() {
    final status = _status;

    if (status == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (status.isGranted) return _scanner();

    final blocked = status.isPermanentlyDenied;

    return Stack(
      children: [
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.warning_amber_rounded),
              Text(
                blocked
                    ? "Включите доступ к камере в настройках"
                    : "Для сканирования QR-кодов нужен доступ к камере",
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment(0, 0.9),
          child: OutlinedButton(
            onPressed: blocked ? openAppSettings : _requestPermission,
            child: Text(blocked ? "Открыть настройки" : "Разрешить"),
          ),
        ),
      ],
    );
  }

  Widget _scanner() {
    final vm = context.read<ScannerViewModel>();

    return Scaffold(
      backgroundColor: Colors.black,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double boxSize = 250;
          final scanWindow = Rect.fromLTWH(
            (constraints.maxWidth - boxSize) / 2,
            (constraints.maxHeight - boxSize) / 2,
            boxSize,
            boxSize,
          );

          return Stack(
            children: [
              MobileScanner(
                scanWindow: scanWindow,
                controller: _scannerController,
                onDetect: (capture) async {
                  await _onDetect(capture, context, vm);
                },
              ),

              CustomPaint(
                size: Size(constraints.maxWidth, constraints.maxHeight),
                painter: ScannerOverlayPainter(),
              ),

              Align(
                alignment: Alignment(0, -0.5),
                child: Text(
                  style: TextStyle(color: Colors.white),
                  "Наведите камеру на QR-код",
                ),
              ),

              Align(
                alignment: Alignment(0, 0.75),
                child: FloatingActionButton(
                  child: Icon(
                    _torchFlag
                        ? Icons.flashlight_off_rounded
                        : Icons.flashlight_on_rounded,
                  ),
                  onPressed: () {
                    _scannerController.toggleTorch();
                    setState(() {
                      _torchFlag = !_torchFlag;
                    });
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
