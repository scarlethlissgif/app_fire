import 'package:app_frie/main.dart';
import 'package:material_ui/material_ui.dart';

class Listascreen extends StatelessWidget {
  const Listascreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: lista(),
    );
  }
}
Future <List> leerSupabase() async{
  final data = await supabase
  .from('dinosaurio')
  .select();

  return data;
}

Widget lista(){
  return FutureBuilder(future: leerSupabase(), builder: ((context, snapshot) {
    if(snapshot.hasData){
      final data = snapshot.data!;

      return ListView.builder(itemCount: data.length, itemBuilder:(context, index) {
        final dinosaurio = data[index];

        return Card(
          child: ListTile(
            title: Text(dinosaurio['nombre']),
            trailing: IconButton(onPressed: ()=>eliminar(dinosaurio['id']), icon: Icon(Icons.delete_forever)),
          ),
        );
      },);
    }else{
      return CircularProgressIndicator();
    }
  }));
}

Future<void>eliminar(String id) async{
  await supabase
  .from('dinosaurio')
  .delete()
  .eq('id', id);
}