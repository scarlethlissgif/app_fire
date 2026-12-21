import 'package:app_frie/screens/guardarScreen.dart';
import 'package:app_frie/screens/listaScreen.dart';
import 'package:app_frie/screens/loginScreen.dart';
import 'package:app_frie/screens/registroScreen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/guardar',
      routes: {
        '/':(context) => Loginscreen(),
        '/registro':(context) => Registroscreen(),
        '/guardar':(context) => Guardarscreen(),
        'leer':(context) => Listascreen()
      },
    );
  }
}
