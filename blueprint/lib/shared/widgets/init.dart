import 'package:flutter/widgets.dart';

/// Wrapper exposing the lifecycle hooks of a [State] declaratively, so a
/// stateless widget can react to them.
class Init extends StatefulWidget {
  const Init({
    super.key,
    this.onInit,
    this.onInitPostFrame,
    this.onDidChangeDependencies,
    this.onDispose,
    required this.child,
  });

  /// Called synchronously in [State.initState].
  final VoidCallback? onInit;

  /// Called after the first frame, unless the widget was disposed meanwhile.
  final VoidCallback? onInitPostFrame;

  /// Called every time [State.didChangeDependencies] runs, including the
  /// initial call right after [State.initState].
  final VoidCallback? onDidChangeDependencies;

  final VoidCallback? onDispose;

  final Widget child;

  @override
  State<Init> createState() => _InitState();
}

class _InitState extends State<Init> {
  @override
  void initState() {
    super.initState();
    widget.onInit?.call();
    if (widget.onInitPostFrame != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          widget.onInitPostFrame?.call();
        }
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    widget.onDidChangeDependencies?.call();
  }

  @override
  void dispose() {
    widget.onDispose?.call();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
