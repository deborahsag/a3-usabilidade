import 'package:material_ui/material_ui.dart';

final ThemeData temaClaro = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  colorScheme: const ColorScheme.light(
    // Cores principais
    primary: Color(0xFF3269B8),
    onPrimary: Color(0xFFFFFFFF),

    secondary: Color(0xFFC43250),
    onSecondary: Color(0xFFFFFFFF),

    tertiary: Color(0xFF8A6D00),
    onTertiary: Color(0xFFFFFFFF),

    // Superfícies
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF171A21),
    onSurfaceVariant: Color(0xFF555E6B),
    surfaceContainerHighest: Color(0xFFEDF0F5),

    // Erros
    error: Color(0xFFC43250),
    onError: Color(0xFFFFFFFF),

    // Bordas
    outline: Color(0xFF7C8796),
    outlineVariant: Color(0xFF7C8796),
  ),

  // Fundo das páginas
  scaffoldBackgroundColor: const Color(0xFFF5F7FA),

  // Divisórias
  dividerColor: const Color(0xFFB0B7C3),

  // Campos de texto
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFFFFFFFF),
    hintStyle: const TextStyle(
      color: Color(0xFF626C7A),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(
        color: Color(0xFF7C8796),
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
    backgroundColor: Color(0xFFFFFFFF),
  ),

  // Menus
  popupMenuTheme: const PopupMenuThemeData(
    color: Color(0xFFFFFFFF),
  ),

  // Toasts / SnackBars
  snackBarTheme: const SnackBarThemeData(
    backgroundColor: Color(0xFF222630),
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
