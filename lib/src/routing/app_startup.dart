import 'package:flutter/material.dart';

typedef AppStartupWidgetBuilder = Widget Function(BuildContext context);

class AppStartupWidget extends StatelessWidget {
  const AppStartupWidget({
    super.key,
    required this.onLoaded,
  });

  final AppStartupWidgetBuilder onLoaded;

  @override
  Widget build(BuildContext context) {
    return onLoaded(context);
  }
}
