import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class NavButton extends StatelessWidget {
  final String label;
  final String routeName;
  const NavButton({super.key, required this.label, required this.routeName});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: () => Navigator.pushNamed
    (context, routeName), child: Text(label));
  }
}