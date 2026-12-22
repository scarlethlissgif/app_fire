import 'package:firebase_database/firebase_database.dart';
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

//leer desde firebase
Future <List> leer() async {
  final snapshot = await FirebaseDatabase.instance.ref("dinosaurios/").get();

  if(!snapshot.exists){
    return[];
  }

  return snapshot.children.map((dinosaurios){
    final data = Map.from(dinosaurios.value as Map);

    return{
      'id':dinosaurios.key,
      'nombre':data['nombre'],
      'peso':data['peso']
      };
    
  }).toList();
}


Widget lista(){
  return FutureBuilder(future: leer(), builder:(context, snapshot) {
    if (snapshot.hasData){
      final data = snapshot.data!;
      return ListView.builder (itemCount: data.length, itemBuilder:(context, index) {
        final dinosaurios =data[index];

        return Card(
          child: ListTile(
            title: Text(dinosaurios["nombre"]),
            trailing: Text(dinosaurios['peso'].toString()),
            leading: Text(dinosaurios['id']),
            onTap: () => eliminar(dinosaurios['id'], context),
          
          ),
        );
      },);
    }else{
      return CircularProgressIndicator();
    }
  },);
}

Future<void> eliminar(String id, context) async {
  DatabaseReference ref = FirebaseDatabase.instance.ref("dinosuarios/$id");
  
  showDialog(context: context, builder: (context) => 
  AlertDialog(
    title: Text(" Advertencia"),
    content: Text("Deseas eliminar este elemento?"),
    actions: [
      TextButton(onPressed: ()=>Navigator.pop(context), child: Text("No")),

      FilledButton.icon(
        onPressed: () async {await ref.remove();
      Navigator.pop(context);},
      label: Text("Si"),
      icon: Icon(Icons.delete),)
    ],

  ),);


  


  
}