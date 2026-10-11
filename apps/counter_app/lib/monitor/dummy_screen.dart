import 'package:material_ui/material_ui.dart';

class DummyScreen extends StatelessWidget {
  const DummyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage("assets/images/background.jpg"), fit: BoxFit.cover),
      ),
    );
  }
}
