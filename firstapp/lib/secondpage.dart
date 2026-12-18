import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firstapp/nav_button.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    // final message =
    //     ModalRoute.of(context)?.settings.arguments as String? ?? 'No data';
    String message;
    final route = ModalRoute.of(context);

    if (route != null && route.settings.arguments != null) {
      message = route.settings.arguments as String;
    } else {
      message = 'No data';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text("This is Second Page"),
            Text("The submitted data $message"),
            NavButton(label: "Go to Main Page", routeName: '/'),
            NavButton(label: "Go to Second Page", routeName: '/page2', arguments: "Hello World"),
            NavButton(label: "Go to Third Page", routeName: '/page3', arguments: {'name': 'Katika', 'age': 21},
            ),
          ],
        ),
      ),
    );
  }
}