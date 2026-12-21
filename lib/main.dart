import 'package:app_frie/screens/guardarScreen.dart';
import 'package:app_frie/screens/listaScreen.dart';
import 'package:app_frie/screens/loginScreen.dart';
import 'package:app_frie/screens/registroScreen.dart';
import 'package:material_ui/material_ui.dart';
//firebase
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

Future<void> main() async {
  //fire paso 4
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(AppFire());
}

class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/leer',
      routes: {
        '/': (context) => Loginscreen(),
        '/registro': (context) => Registroscreen(),
        '/guardar': (context) => Guardarscreen(),
        '/leer': (context) => Listascreen(),
      },
    );
  }
}
