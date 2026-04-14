
import 'package:flutter/material.dart';

class Menudrawerperfil extends StatefulWidget {
  const Menudrawerperfil({super.key});

  @override
  State <Menudrawerperfil> createState() =>  MenudrawerperfilState();
}

class  MenudrawerperfilState extends State <Menudrawerperfil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Text('perfil'),
        backgroundColor: Color(0xFF60B5FF),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage('https://picsum.photos/330/200', scale: 1.0),
            ),
          ),
          SizedBox(height: 16),
          Center(
            child: Column(
              children: [
                Text(
                  "Nombre de Usuario",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,

                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "zen833053@gmail.com",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                
              ],
            
            ),
          ),
          SizedBox(height: 32),
          ListTile(
            leading: Icon(Icons.badge,color: Color(0xFF60B5FF)),
            title: Text("Numero de licencia"),
            subtitle: Text("123456789"),

          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.lock, color: Color(0xFF60B5FF)),
            title: Text("Cambiar contraseña"),
            onTap:() {
              
            },
          ),
        ],
      ),

    );
  }
}