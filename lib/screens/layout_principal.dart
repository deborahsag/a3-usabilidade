import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'package:a3_usabilidade/capsula.dart';

class LayoutPrincipal extends StatefulWidget {
  const LayoutPrincipal({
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
  State<LayoutPrincipal> createState() => _LayoutPrincipalState();
}

class _LayoutPrincipalState extends State<LayoutPrincipal> {
  int currentPageIndex = 0;

  List<Ideia> ideias = [];
  List<Projeto> projetos = [];

  bool carregandoIdeias = true;
  String? erroIdeias;

  bool carregandoProjetos = true;
  String? erroProjetos;

  @override
  void initState() {
    super.initState();

    _carregarIdeias();
    _carregarProjetos();
  }

  Future<void> _carregarIdeias() async {
    setState(() {
      carregandoIdeias = true;
      erroIdeias = null;
    });

    try {
      final ideiasCarregadas = await IdeiaService.listarIdeias();

      if (!mounted) return;

      setState(() {
        ideias = ideiasCarregadas;
        carregandoIdeias = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        erroIdeias = e.toString();
        carregandoIdeias = false;
      });
    }
  }

  Widget _construirHistoricoIdeias() {
    if (carregandoIdeias) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (erroIdeias != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Não foi possível carregar as ideias.'),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _carregarIdeias,
              child: const Text('Tentar novamente'),
            ),
          ],
        ),
      );
    }

    return HistoricoIdeias(
      ideias: ideias,
      onIdeiaAtualizada: atualizarIdeia,
      onIdeiaExcluida: excluirIdeia,
      onProjetoCriado: (projeto) {
        setState(() {
          projetos.add(projeto);
        });
      },
      onProjetoAtualizado: atualizarProjeto,
      onProjetoExcluido: excluirProjeto,
    );
  }

  Future<void> _carregarProjetos() async {
    setState(() {
      carregandoProjetos = true;
      erroProjetos = null;
    });

    try {
      final projetosCarregados = await ProjetoService.listarProjetos();

      if (!mounted) return;

      setState(() {
        projetos = projetosCarregados;
        carregandoProjetos = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        erroProjetos = e.toString();
        carregandoProjetos = false;
      });
    }
  }

  Widget _construirHistoricoProjetos() {
    if (carregandoProjetos) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (erroProjetos != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Não foi possível carregar os projetos.'),
            const SizedBox(height: 12),
            TextButton(
              onPressed: _carregarProjetos,
              child: const Text('Tentar novamente'),
            ),
          ],
        ),
      );
    }

    return HistoricoProjetos(
      projetos: projetos,
      onProjetoAtualizado: atualizarProjeto,
      onProjetoExcluido: excluirProjeto,
    );
  }

  List<T> _atualizarRegistro<T>(
    List<T> registros,
    T registroAtualizado,
    String Function(T) obterId,
  ) {
    return registros.map((registro) {
      return obterId(registro) == obterId(registroAtualizado)
          ? registroAtualizado
          : registro;
    }).toList();
  }

  List<T> _excluirRegistro<T>(
    List<T> registros,
    String id,
    String Function(T) obterId,
  ) {
    return registros.where((registro) => obterId(registro) != id).toList();
  }

  void atualizarIdeia(Ideia ideiaAtualizada) {
    setState(() {
      ideias = _atualizarRegistro(
        ideias,
        ideiaAtualizada,
        (ideia) => ideia.id,
      );
    });
  }

  void excluirIdeia(String id) {
    setState(() {
      ideias = _excluirRegistro(
        ideias,
        id,
        (ideia) => ideia.id,
      );
    });
  }

  void atualizarProjeto(Projeto projetoAtualizado) {
    setState(() {
      projetos = _atualizarRegistro(
        projetos,
        projetoAtualizado,
        (projeto) => projeto.id,
      );
    });
  }

  void excluirProjeto(String id) {
    setState(() {
      projetos = _excluirRegistro(
        projetos,
        id,
        (projeto) => projeto.id,
      );
    });
  }

  Future<void> abrirCriarIdeia() async {
    final theme = Theme.of(context);
    
    final novaIdeia = await Navigator.of(context).push<Ideia>(
      MaterialPageRoute(
        builder: (context) => const CriarIdeia(),
      ),
    );

    if (novaIdeia == null || !mounted) return;

    setState(() {
      ideias.add(novaIdeia);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
            children: [
              Icon(Icons.check_circle_outline, color: theme.colorScheme.primary),
              SizedBox(width: 10),
              Text('Ideia criada com sucesso!'),
            ],
          ),
          duration: Duration(seconds: 3),
      ),
    );
  }

  Future<void> abrirConfiguracoes() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Configuracoes(
          themeMode: widget.themeMode,
          onAlterarTema: widget.onAlterarTema,
          escalaTexto: widget.escalaTexto,
          onAlterarEscalaTexto: widget.onAlterarEscalaTexto,
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        title: SvgPicture.asset(
          'assets/images/logo.svg',
          height: 42,
        ),
        centerTitle: true,
        leading: IconButton.outlined(
          icon: IconTheme(
            data: const IconThemeData(
              applyTextScaling: false,
            ),
            child: Icon(
              Icons.settings,
              color: theme.colorScheme.tertiary,
              size: 24,
            ),
          ),
          constraints: const BoxConstraints(
            minWidth: 48,
            minHeight: 48,
            maxWidth: 48,
            maxHeight: 48,
          ),
          padding: EdgeInsets.zero,
          tooltip: 'Configurações',
          hoverColor: theme.colorScheme.primary.withValues(alpha: 0.2),
          onPressed: abrirConfiguracoes,
        ),
      ),

      bottomNavigationBar: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(1.0),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            // Altura do componente
            height: 80 * widget.escalaTexto,

            // Ícones
            iconTheme: WidgetStateProperty.resolveWith((estados) {
              return IconThemeData(
                size: 24 * widget.escalaTexto,
                applyTextScaling: false,
                color: estados.contains(WidgetState.selected)
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              );
            }),

            // Rótulos
            labelTextStyle: WidgetStateProperty.resolveWith((estados) {
              return TextStyle(
                fontSize: 12 * widget.escalaTexto,
                fontWeight: estados.contains(WidgetState.selected)
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: estados.contains(WidgetState.selected)
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              );
            }),

            // Indicador de seleção
            indicatorColor: theme.colorScheme.primary.withValues(alpha: 0.2),
            indicatorShape: const StadiumBorder(),

            // Espaçamento dos rótulos
            labelPadding: EdgeInsets.only(top: 4 * widget.escalaTexto),

            // Comportamento dos rótulos
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          ),
          child: NavigationBar(
            onDestinationSelected: (int index) {
              setState(() {
                currentPageIndex = index;
              });
            },
            selectedIndex: currentPageIndex,
            destinations: const <Widget>[
              NavigationDestination(
                selectedIcon: Icon(Icons.home),
                icon: Icon(Icons.home_outlined),
                label: 'Página Inicial',
              ),
              NavigationDestination(
                icon: Icon(Icons.tips_and_updates),
                label: 'Ideias',
              ),
              NavigationDestination(
                icon: Icon(Icons.folder_special),
                label: 'Projetos',
              ),
            ],
          ),
        ),
      ),
      

      body: <Widget>[

        /// Página Inicial
        PaginaInicial(onCriarIdeia: abrirCriarIdeia),

        /// Histórico de Ideias
        _construirHistoricoIdeias(),
        
        /// Histórico de Projetos
        _construirHistoricoProjetos(),
      ][currentPageIndex],
    );
  }
}
