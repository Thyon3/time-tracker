import 'package:flutter/material.dart';

class GoRouterDelegateListener extends StatelessWidget {
  const GoRouterDelegateListener({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return child;
  }
}
