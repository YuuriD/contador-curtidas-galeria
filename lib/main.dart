import 'package:flutter/material.dart';

void main() {
  runApp(const AppCurtidas());
}

class AppCurtidas extends StatefulWidget {
  const AppCurtidas({super.key});

  @override
  State<AppCurtidas> createState() => _AppCurtidasState();
}

class _AppCurtidasState extends State<AppCurtidas> {
  bool _modoEscuroAtivo = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Galeria Urbana',
      themeMode: _modoEscuroAtivo ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0E7490),
          brightness: Brightness.light,
          primary: const Color(0xFF0E7490),
          secondary: const Color(0xFFDB2777),
          surface: const Color(0xFFFFFFFF),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F8),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF22D3EE),
          brightness: Brightness.dark,
          primary: const Color(0xFF22D3EE),
          secondary: const Color(0xFFF472B6),
          surface: const Color(0xFF15202B),
        ),
        scaffoldBackgroundColor: const Color(0xFF08111A),
        useMaterial3: true,
      ),
      home: TelaContador(
        modoEscuroAtivo: _modoEscuroAtivo,
        onTemaAlternado: (valor) {
          setState(() {
            _modoEscuroAtivo = valor;
          });
        },
      ),
    );
  }
}

class TelaContador extends StatefulWidget {
  final bool modoEscuroAtivo;
  final ValueChanged<bool> onTemaAlternado;

  const TelaContador({
    super.key,
    required this.modoEscuroAtivo,
    required this.onTemaAlternado,
  });

  @override
  State<TelaContador> createState() => _TelaContadorState();
}

class _TelaContadorState extends State<TelaContador> {
  int _curtidas = 0;

  void _curtir() {
    setState(() {
      _curtidas++;
    });
  }

  void _removerCurtida() {
    if (_curtidas == 0) return;

    setState(() {
      _curtidas--;
    });
  }

  void _zerarCurtidas() {
    setState(() {
      _curtidas = 0;
    });
  }

  int get _proximaMeta {
    if (_curtidas < 10) return 10;
    if (_curtidas < 30) return 30;
    if (_curtidas < 60) return 60;
    if (_curtidas < 100) return 100;
    return 150;
  }

  double get _progressoMeta {
    final progresso = _curtidas / _proximaMeta;
    return progresso.clamp(0, 1).toDouble();
  }

  String get _statusPostagem {
    if (_curtidas >= 100) return 'Obra em destaque na galeria';
    if (_curtidas >= 60) return 'A arte virou assunto no bairro';
    if (_curtidas >= 30) return 'Muita gente parou para olhar';
    if (_curtidas >= 10) return 'A postagem esta ganhando ritmo';
    if (_curtidas >= 1) return 'Primeiras curtidas chegando';
    return 'Publique a arte e veja as curtidas subirem';
  }

  String get _nivelPopularidade {
    if (_curtidas >= 100) return 'Destaque';
    if (_curtidas >= 60) return 'Viral';
    if (_curtidas >= 30) return 'Popular';
    if (_curtidas >= 10) return 'Crescendo';
    return 'Novo post';
  }

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final textoPrincipal = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Galeria Urbana',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => widget.onTemaAlternado(!widget.modoEscuroAtivo),
            icon: Icon(
              widget.modoEscuroAtivo ? Icons.light_mode : Icons.dark_mode,
            ),
            tooltip: 'Alterar tema',
          ),
          IconButton(
            onPressed: _zerarCurtidas,
            icon: const Icon(Icons.restart_alt),
            tooltip: 'Zerar contador',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _CabecalhoPostagem(
                nivelPopularidade: _nivelPopularidade,
                modoEscuroAtivo: widget.modoEscuroAtivo,
              ),
              const SizedBox(height: 18),
              _CartaoArte(curtidas: _curtidas),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: cores.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: cores.outlineVariant),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _statusPostagem,
                      style: textoPrincipal.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: _progressoMeta,
                        minHeight: 12,
                        color: cores.secondary,
                        backgroundColor: cores.secondary.withValues(
                          alpha: 0.16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Meta atual: $_curtidas de $_proximaMeta curtidas',
                      style: textoPrincipal.bodyMedium?.copyWith(
                        color: cores.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _ResumoNumero(
                      icone: Icons.favorite,
                      titulo: 'Curtidas',
                      valor: '$_curtidas',
                      cor: cores.secondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ResumoNumero(
                      icone: Icons.flag,
                      titulo: 'Proxima meta',
                      valor: '$_proximaMeta',
                      cor: cores.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _curtir,
                      icon: const Icon(Icons.favorite_border),
                      label: const Text('Curtir'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        textStyle: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  IconButton.filledTonal(
                    onPressed: _curtidas == 0 ? null : _removerCurtida,
                    icon: const Icon(Icons.remove),
                    tooltip: 'Remover curtida',
                    style: IconButton.styleFrom(fixedSize: const Size(56, 56)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CabecalhoPostagem extends StatelessWidget {
  final String nivelPopularidade;
  final bool modoEscuroAtivo;

  const _CabecalhoPostagem({
    required this.nivelPopularidade,
    required this.modoEscuroAtivo,
  });

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: modoEscuroAtivo
            ? const Color(0xFF101A25)
            : const Color(0xFFE6F7FA),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: cores.primary,
            child: const Icon(Icons.brush, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '@arte_da_rua',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Novo mural publicado no centro',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: cores.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Chip(
            label: Text(nivelPopularidade),
            avatar: const Icon(Icons.local_fire_department, size: 18),
            backgroundColor: cores.secondaryContainer,
            labelStyle: TextStyle(
              color: cores.onSecondaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CartaoArte extends StatelessWidget {
  final int curtidas;

  const _CartaoArte({required this.curtidas});

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: Stack(
        children: [
          AspectRatio(
            aspectRatio: 4 / 5,
            child: Image.asset(
              'assets/mural.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: cores.primaryContainer,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate,
                        color: cores.onPrimaryContainer,
                        size: 72,
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: Text(
                          'Coloque sua imagem em assets/mural.jpg',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: cores.onPrimaryContainer,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.58),
                  ],
                  stops: const [0.55, 1],
                ),
              ),
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 18,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.58),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Cores no concreto',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: cores.secondary,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.favorite,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$curtidas',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResumoNumero extends StatelessWidget {
  final IconData icone;
  final String titulo;
  final String valor;
  final Color cor;

  const _ResumoNumero({
    required this.icone,
    required this.titulo,
    required this.valor,
    required this.cor,
  });

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cores.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: cores.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icone, color: cor),
          const SizedBox(height: 10),
          Text(
            titulo,
            style: TextStyle(
              color: cores.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            valor,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
