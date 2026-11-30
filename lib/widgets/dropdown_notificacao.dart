import 'package:material_ui/material_ui.dart';

import 'package:a3_usabilidade/capsula.dart';

class DropdownNotificacao extends StatelessWidget {
  const DropdownNotificacao({
    super.key,
    required this.notificacao,
    required this.onChanged,
  });

  final int notificacao;
  final ValueChanged<int> onChanged;
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 8,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            NotificacaoHelper.icone(notificacao),
            color: NotificacaoHelper.cor(
              notificacao,
              theme,
            ),
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'Notificações',
            style: theme.textTheme.titleMedium,
          ),
          const Spacer(),
          DropdownButton<int>(
            value: notificacao,
            isDense: true,
            underline: const SizedBox.shrink(),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: NotificacaoHelper.cor(
                notificacao,
                theme,
              ),
            ),
            iconEnabledColor: NotificacaoHelper.cor(
              notificacao,
              theme,
            ),
            items: NotificacaoHelper.opcoes(theme),
            onChanged: (valor) {
              if (valor == null) return;
              onChanged(valor);
            },
          ),
        ],
      ),
    );
  }
}