import 'package:material_ui/material_ui.dart';

import 'package:a3_usabilidade/capsula.dart';


void main() {
  runApp(const CapsulaApp());
}


class CapsulaApp extends StatelessWidget {
  const CapsulaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cápsula',
      theme: temaClaro,
      home: const LayoutPrincipal(),
    );
  }
}
