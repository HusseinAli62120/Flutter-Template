import 'package:material_ui/material_ui.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              FilledButton(
                onPressed: () {
                  debugPrint('This is a cool template');
                },
                child: const Text("Click Me!!!"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
