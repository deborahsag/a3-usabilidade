import 'package:material_ui/material_ui.dart';

import 'package:a3_usabilidade/capsula.dart';


void main() {
  runApp(const CapsulaApp());
}


class CapsulaApp extends StatefulWidget {
  const CapsulaApp({super.key});

  @override
  State<CapsulaApp> createState() => _CapsulaAppState();
}

class _CapsulaAppState extends State<CapsulaApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void alterarTema(ThemeMode novoTema) {
    setState(() {
      _themeMode = novoTema;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cápsula',
      theme: temaClaro,
      darkTheme: temaEscuro,
      themeMode: _themeMode,
      home: LayoutPrincipal(
        themeMode: _themeMode,
        onAlterarTema: alterarTema,
      ),
    );
  }
}
