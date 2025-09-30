import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

// -----------------------------------------------------------------------------
// 1. Ponto de Entrada do Aplicativo
// -----------------------------------------------------------------------------
void main() {
  runApp(const DadosApp());
}

class DadosApp extends StatelessWidget {
  const DadosApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Cor de Semente (Seed) padrão para o Material 3
    const defaultSeedColor = Color(0xFF4F46E5); // Um tom de Indigo/Roxo

    return MaterialApp(
      title: 'Jogo de Dados',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light, 
        // Define o esquema de cores primário (usado em botões, app bar, etc.)
        colorScheme: ColorScheme.fromSeed(seedColor: defaultSeedColor),
        // Estilo de texto global
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.bold),
        ),
        // Configuração de botões para uniformidade
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      home: const HomeScreen(), 
      debugShowCheckedModeBanner: false,
    );
  }
}

// -----------------------------------------------------------------------------
// 2. Tela Inicial (HomeScreen) - Com Card Reintroduzido
// -----------------------------------------------------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Mostra o Bottom Sheet Explicativo
  void _mostrarExplicacao(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(24.0),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Como o Jogo de Dados Funciona',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: cs.primary,
                ),
              ),
              const Divider(height: 20),
              const Text(
                'O objetivo é simular o lançamento de dois dados de seis faces.\n\n'
                '1. **Jogar**: Leva à tela de lançamento.\n'
                '2. **Lançar dados**: Inicia a **animação de rotação** e sorteia valores aleatórios de 1 a 6 para cada dado.\n'
                '3. **Resultado**: A soma dos valores finais é exibida no topo.\n'
                '4. **Resetar**: Volta os dois dados para o valor inicial (1 e 1).',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('FECHAR'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    
    return Scaffold(
      // Fundo em tom pastel claro, similar ao das imagens
      backgroundColor: const Color(0xFFF0F8FF), 
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // LOGO: Imagem do Dado (Recuperada da imagem original)
                Image.asset(
                  'assets/img/dado05.png', // Tentando carregar o asset original
                  width: 200, // Tamanho aumentado para corresponder à imagem
                  height: 200,
                  fit: BoxFit.contain,
                  // Fallback seguro: se a imagem não carregar, usa o ícone
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.casino, 
                    size: 150, 
                    color: primaryColor.withOpacity(0.8), // Cor mais suave
                  ),
                ),
                const SizedBox(height: 40),

                // Card de Boas-vindas (Conforme a imagem)
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text(
                          'Bem-vindo ao Jogo de Dados',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: 22, // Um pouco menor, como na imagem
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF333333),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Toque em "Jogar" para ir à tela do jogo. Na próxima tela, você verá dois dados e poderá lançá-los com animação de rotação.',
                          textAlign: TextAlign.start,
                          style: TextStyle(fontSize: 15, color: Colors.grey),
                        ),
                        const SizedBox(height: 32),
                        
                        // Botões de Navegação (Alinhamento em linha)
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.icon(
                                icon: const Icon(Icons.apps_rounded),
                                label: const Text('Jogar'),
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => const GameScreen(),
                                    ),
                                  );
                                },
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  textStyle: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                icon: const Icon(Icons.info_outline),
                                label: const Text('Como funciona'),
                                onPressed: () => _mostrarExplicacao(context),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  textStyle: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// -----------------------------------------------------------------------------
// 3. Tela do Jogo (GameScreen) - Layout Original
// -----------------------------------------------------------------------------
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final _random = Random();
  
  int _dado1 = 1;
  int _dado2 = 1;
  double _rotacao1 = 0.0;
  double _rotacao2 = 0.0;
  bool _isRolling = false;
  Timer? _timer;

  // Constrói o caminho do asset
  String _getDadoAsset(int valor) {
    return 'assets/img/dado${valor.toString().padLeft(2, '0')}.png';
  }

  // Mapeamento de Valor do Dado para o Ícone correspondente (Fallback)
  IconData _getDadoIcon(int valor) {
    switch (valor) {
      case 1: return Icons.looks_one;
      case 2: return Icons.looks_two;
      case 3: return Icons.looks_3;
      case 4: return Icons.looks_4;
      case 5: return Icons.looks_5;
      case 6: return Icons.looks_6;
      default: return Icons.casino;
    }
  }

  // Widget do Dado (Tenta usar a Imagem, SEM CONTAINER)
  Widget _dadoWidget(int valor, double rotacao, Color primaryColor) {
    const size = 140.0;
    return AnimatedRotation(
      turns: rotacao,
      duration: const Duration(milliseconds: 220), 
      curve: Curves.easeOut,
      
      child: Image.asset(
        _getDadoAsset(valor),
        width: size,
        height: size,
        fit: BoxFit.contain,
        // FALLBACK SEGURO: Se a imagem não for encontrada, usa o ÍCONE
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            _getDadoIcon(valor),
            size: size,
            color: primaryColor.withOpacity(0.8),
          );
        },
      ),
    );
  }

  // Lógica principal de lançamento e animação
  void _lancarDados() {
    if (_isRolling) return;

    setState(() => _isRolling = true);

    const totalTicks = 15; 
    const intervalo = Duration(milliseconds: 70); 
    int tick = 0;

    _timer?.cancel();
    _timer = Timer.periodic(intervalo, (timer) {
      tick++;

      setState(() {
        _rotacao1 += 0.35; 
        _rotacao2 += 0.42; 
        
        _dado1 = _random.nextInt(6) + 1;
        _dado2 = _random.nextInt(6) + 1;
      });

      if (tick >= totalTicks) {
        setState(() {
          _dado1 = _random.nextInt(6) + 1;
          _dado2 = _random.nextInt(6) + 1;
          _isRolling = false;
        });
        timer.cancel();
      }
    });
  }

  // Reinicia os dados para 1 e 1
  void _resetar() {
    if (_isRolling) return;
    
    setState(() {
      _dado1 = 1;
      _dado2 = 1;
      _rotacao1 = 0.0;
      _rotacao2 = 0.0;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resultado = _dado1 + _dado2;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      // Fundo em tom pastel claro, similar ao das imagens
      backgroundColor: const Color(0xFFF0F8FF), 
      appBar: AppBar(
        title: const Text('Tela do Jogo'),
        centerTitle: true,
        backgroundColor: Colors.transparent, // Transparente para usar a cor de fundo
        foregroundColor: primaryColor, // Ícone de volta na cor primária
        elevation: 0, // Sem sombra
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Indicador de Resultado (Widget Pill-shaped)
            Center(
              child: Container(
                margin: const EdgeInsets.only(top: 16, bottom: 40),
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1), // Cor clara como nas imagens
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: primaryColor.withOpacity(0.3)),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return ScaleTransition(scale: animation, child: child);
                  },
                  key: ValueKey<int>(resultado),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.menu_book, color: primaryColor, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Resultado: $resultado',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const Spacer(),

            // Dados Lado a Lado
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dadoWidget(_dado1, _rotacao1, primaryColor),
                const SizedBox(width: 40),
                _dadoWidget(_dado2, _rotacao2, primaryColor),
              ],
            ),

            const Spacer(flex: 2), 

            // Botões de Controle (Centralizados e na parte inferior)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Botão "Lançar dados"
                  FilledButton.icon(
                    onPressed: _isRolling ? null : _lancarDados,
                    icon: Icon(_isRolling ? Icons.hourglass_empty : Icons.apps_rounded),
                    label: Text(_isRolling ? 'ROLANDO...' : 'Lançar dados'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Botão "Resetar"
                  OutlinedButton.icon(
                    icon: const Icon(Icons.refresh),
                    label: const Text('Resetar'),
                    onPressed: _isRolling ? null : _resetar,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      side: BorderSide(color: primaryColor),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      textStyle: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
