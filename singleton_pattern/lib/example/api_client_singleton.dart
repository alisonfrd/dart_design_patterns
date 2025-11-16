//Singleton + Inge;áo de Dependencias (get_it)

import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

class ApiClient {
  void get(String path) {
    print('get $path');
  }
}

void setupDI() {
  //Registrar um singleton
  getIt.registerLazySingleton<ApiClient>(() => ApiClient());
}

void main() {
  setupDI();
  final api = getIt<ApiClient>(); //Mesma intância em qualquer lugar
  api.get('/users');
}
