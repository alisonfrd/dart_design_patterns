class Logger {
  //1. Criar uma instância unica, criada eager(logo que o app inicia)
  static final Logger _instance = Logger._internal();

  //2. Contrutor privado
  Logger._internal();

  //3. Ponto de acesso publico
  factory Logger() {
    return _instance;
  }

  //4. Metodos da classe
  void log(String message) {
    final now = DateTime.now().toIso8601String();
    print('[$now] $message');
  }
}

/*
Uso

void main(){
  final logger1 = Logger();
  final logger2 = Logger();

  print(logger1 == logger 2); //true

  logger1.log('App iniciado');
}
*/
