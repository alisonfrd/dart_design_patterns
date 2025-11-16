import 'package:flutter/material.dart';

/*
Exercício 1 – Logger Singleton

Implemente um Logger singleton com:

Níveis de log (debug, info, error).

Opção para ativar/desativar logs em produção (isEnabled).

Use esse Logger em um app Flutter simples:

Tela com um botão “Simular erro”.

Ao clicar, chama logger.error('Erro X aconteceu').

Desafio extra:
Prepare uma forma de trocar a implementação do Logger em testes (ex: via interface ou DI).

*/

enum LogLevel { debug, info, error }

class LoggerV2 {
  static final LoggerV2 _instance = LoggerV2._internal();

  LoggerV2._internal();

  factory LoggerV2() {
    return _instance;
  }

  bool _enabled = false;

  bool get enabled => _enabled;
  set enabled(bool value) {
    _enabled = value;
  }

  void debug(String message) => _log(LogLevel.debug, message);
  void info(String message) => _log(LogLevel.info, message);
  void error(String message) => _log(LogLevel.error, message);

  void _log(LogLevel level, String message) {
    if (_enabled) {
      String logPrefix = '';
      switch (level) {
        case LogLevel.debug:
          logPrefix = '[DEBUG]';
          break;
        case LogLevel.info:
          logPrefix = '[INFO]';
          break;
        case LogLevel.error:
          logPrefix = '[ERROR]';
          break;
      }
      String now = DateTime.now().toIso8601String();
      debugPrint('$logPrefix - [$now] $message');
    }
  }
}

// void main() {
//   runApp(LoggerApp());
// }

class LoggerApp extends StatefulWidget {
  const LoggerApp({super.key});

  @override
  State<LoggerApp> createState() => _LoggerAppState();
}

class _LoggerAppState extends State<LoggerApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData.dark(),
      home: LoggerAppWidget(),
    );
  }
}

class LoggerAppWidget extends StatefulWidget {
  const LoggerAppWidget({super.key});

  @override
  State<LoggerAppWidget> createState() => _LoggerAppWidgetState();
}

class _LoggerAppWidgetState extends State<LoggerAppWidget> {
  final logger = LoggerV2();
  String loggerMessage = '';
  String statusDoLogger = 'Desligado em produção';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Logger app'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  logger.enabled = !logger.enabled;
                  statusDoLogger = logger.enabled
                      ? 'Ligado em produção'
                      : 'Desligado em produção';
                });
              },
              child: Text(
                logger.enabled
                    ? 'Ativar log em produção'
                    : 'Desativar em produção',
              ),
            ),
            Text(statusDoLogger),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  logger.error('Erro de autenticação do cliente X!');
                });
              },
              child: Text('Simular Erro'),
            ),
            Text(loggerMessage),
          ],
        ),
      ),
    );
  }
}
