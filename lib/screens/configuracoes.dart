
import 'package:material_ui/material_ui.dart';

class Configuracoes extends StatelessWidget {
  const Configuracoes({
    super.key,
    required this.themeMode,
    required this.onAlterarTema,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onAlterarTema;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        leading: BackButton(
          color: theme.colorScheme.tertiary,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Aparência',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),

          RadioGroup<ThemeMode>(
            groupValue: themeMode,
            onChanged: (ThemeMode? valor) {
              if (valor == null) return;
              onAlterarTema(valor);
            },
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  value: ThemeMode.dark,
                  title: const Text('Escuro'),
                  subtitle: const Text('Automático'),
                ),

                RadioListTile<ThemeMode>(
                  value: ThemeMode.light,
                  title: const Text('Claro'),
                ),

                RadioListTile<ThemeMode>(
                  value: ThemeMode.system,
                  title: const Text('Seguir o tema do dispositivo'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
