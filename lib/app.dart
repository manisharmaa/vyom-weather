import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:viom/core/router/app_router.dart';

/// Root widget for the Viom weather application.
class ViomApp extends StatefulWidget {
  /// Creates a [ViomApp].
  const ViomApp({super.key, this.router});

  /// Optional [GoRouter] override (useful in tests).
  final GoRouter? router;

  @override
  State<ViomApp> createState() => _ViomAppState();
}

class _ViomAppState extends State<ViomApp> {
  late final GoRouter _router = widget.router ?? AppRouter.createRouter();

  @override
  void dispose() {
    if (widget.router == null) {
      _router.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Viom',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF00326B),
      ),
      routerConfig: _router,
    );
  }
}
