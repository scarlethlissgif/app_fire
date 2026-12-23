import 'package:app_frie/screens/guardarScreen.dart';
import 'package:app_frie/screens/listaScreen.dart';
import 'package:app_frie/screens/loginScreen.dart';
import 'package:app_frie/screens/registroScreen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


  Future<void> main() async {
  await Supabase.initialize(
    url: 'https://iltscahsxnsjlqtgzzhs.supabase.co',
    publishableKey: 'sb_publishable_2pKE5bZRJx1qb_Y6OlBmrQ_RWgoqYCu',
  );

  runApp(AppFire());
}

// Get a reference your Supabase client
final supabase = Supabase.instance.client;


class AppFire extends StatelessWidget {
  const AppFire({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/leer',
      routes: {
        '/':(context) => Loginscreen(),
        '/registro':(context) => Registroscreen(),
        '/guardar':(context) => Guardarscreen(),
        '/leer':(context) => Listascreen()
      },
    );
  }
}
