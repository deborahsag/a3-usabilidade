
import 'package:material_ui/material_ui.dart';

class Configuracoes extends StatelessWidget {
  const Configuracoes({
    super.key,
    required this.themeMode,
    required this.onAlterarTema,
    required this.escalaTexto,
    required this.onAlterarEscalaTexto,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onAlterarTema;
  final double escalaTexto;
  final ValueChanged<double> onAlterarEscalaTexto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        leading: IconTheme(
          data: IconThemeData(
            color: theme.colorScheme.tertiary,
            size: 24,
            applyTextScaling: false,
          ),
          child: BackButton(
            color: theme.colorScheme.tertiary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          // Tema          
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
          ),

          const SizedBox(height: 20),

          // Acessibilidade
          Text(
            'Acessibilidade',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),

          Text(
            'Tamanho do texto',
            style: theme.textTheme.titleMedium,
          ),

          RadioGroup<double>(
            groupValue: escalaTexto,
            onChanged: (double? valor) {
              if (valor == null) return;
              onAlterarEscalaTexto(valor);
            },
            child: const Column(
              children: [
                RadioListTile<double>(
                  value: 1.0,
                  title: Text('Padrão'),
                ),
                RadioListTile<double>(
                  value: 1.5,
                  title: Text('Médio'),
                ),
                RadioListTile<double>(
                  value: 2.0,
                  title: Text('Grande'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
