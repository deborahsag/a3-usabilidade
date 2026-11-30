import 'package:material_ui/material_ui.dart';

final ThemeData temaEscuro = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  colorScheme: const ColorScheme.dark(
    // Cores principais
    primary: Color(0xFF2978FF),
    onPrimary: Color(0xFFFFFFFF),

    secondary: Color(0xFFFF1744),
    onSecondary: Color(0xFFFFFFFF),

    tertiary: Color(0xFFFFE900),
    onTertiary: Color(0xFF171A21),

    // Superfícies
    surface: Color(0xFF171A21),
    onSurface: Color(0xFFF5F7FA),
    onSurfaceVariant: Color(0xFFB0B7C3),
    surfaceContainerHighest: Color(0xFF222630),

    // Erros
    error: Color(0xFFFF1744),
    onError: Color(0xFF171A21),

    // Bordas
    outline: Color(0xFF3B4352),
    outlineVariant: Color(0xFF3B4352),
  ),

  // Fundo das páginas
  scaffoldBackgroundColor: const Color(0xFF222630),

  // Divisórias
  dividerColor: const Color(0xFF3B4352),

  // Campos de texto
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF171A21),
    hintStyle: const TextStyle(
      color: Color(0xFF737D8C),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
        color: Color(0xFF3B4352),
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(
        color: Color(0xFF2978FF),
        width: 2,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
  ),

  // Janelas modais
  dialogTheme: const DialogThemeData(
    backgroundColor: Color(0xFF222630),
  ),

  // Menus
  popupMenuTheme: const PopupMenuThemeData(
    color: Color(0xFF222630),
  ),

  // Toasts / SnackBars
  snackBarTheme: const SnackBarThemeData(
    backgroundColor: Color(0xFF171A21),
    contentTextStyle: TextStyle(
      color: Color(0xFFF5F7FA),
    ),
    behavior: SnackBarBehavior.floating,
  ),

  // Tamanho dos ícones
  iconTheme: const IconThemeData(
    size: 24,
    applyTextScaling: true,
  ),
);
