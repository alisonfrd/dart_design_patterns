/// Se a craição é cara e você quer instanciar só se for realmente necessário
class Config {
  static Config? _instance;

  Config._();

  factory Config() {
    _instance ??= Config._();

    return _instance!;
  }

  String apiBaseurl = 'https://api.example.com';
}
