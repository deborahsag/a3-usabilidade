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
  // Tema e acessibilidade
  ThemeMode _themeMode = ThemeMode.dark;
  double _escalaTexto = 1.0;

  void alterarTema(ThemeMode novoTema) {
    setState(() {
      _themeMode = novoTema;
    });
  }

  void alterarEscalaTexto(double novaEscala) {
    setState (() {
      _escalaTexto = novaEscala;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cápsula',
      theme: temaClaro,
      darkTheme: temaEscuro,
      themeMode: _themeMode,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);

        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: TextScaler.linear(_escalaTexto),
          ),
          child: child!,
        );
      },
      home: LayoutPrincipal(
        themeMode: _themeMode,
        onAlterarTema: alterarTema,
        escalaTexto: _escalaTexto,
        onAlterarEscalaTexto: alterarEscalaTexto,
      ),
    );
  }
}
