
import 'package:alquilerautos/Views/menuPrincipal.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final Color fondo = Color.fromARGB(255, 224, 62, 34);
  final Color encabezado = Color.fromARGB(255, 15, 15, 15);
  final Color campos = Color(0xFFFFECDB);
  final Color boton =Color.fromARGB(255, 15, 138, 240);
  final Color texto =Color(0xFF222222);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,
      body: Padding(
        padding:const EdgeInsets.all(20.0),
        child:ListView(
        shrinkWrap: true,
        children: [
          Icon(
            Icons.person_pin,
            size: 80,
            color: encabezado,
          ),
          SizedBox(height: 16),
          Text("Bienvenido",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: encabezado
          )
          ),
          SizedBox(height: 8),
          Text(
            'Inicia sesion para continuar',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: texto.withOpacity(0.7)),

          ),
          SizedBox(height: 90),
          TextField(
            style: TextStyle(color: texto),
            decoration:  InputDecoration(
              filled: true,
              fillColor: campos,
              labelText: "correo electrocnico",
              labelStyle: TextStyle(color: texto),
              prefixIcon: Icon(Icons.email,color: encabezado),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none),
              )
            ),
            SizedBox(height: 16),
            TextField(
              obscureText: true,
              style: TextStyle(color: texto),
              decoration: InputDecoration(
                filled: true,
                fillColor: campos,
                labelText: "contraseña",
                labelStyle: TextStyle(color: texto),
                prefixIcon: Icon(Icons.password, color: encabezado),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none),
             ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: (){
                Navigator.push(
                  context,
                   MaterialPageRoute(
                    builder: (context) => Menuprincipal()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: boton,
                minimumSize: Size(double.infinity, 48)),
                child: Text(
                  "iniciar sesion",
                  style:TextStyle(fontSize: 16, color: Colors.white) ,
                )),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '¿Olvidaste tu contraseña',
                      style:  TextStyle(color:  texto),
                    ),
                    TextButton(
                      onPressed: () {},
                      child:  Text(
                        'Recuperar',
                        style: TextStyle(
                          color: encabezado, fontWeight: FontWeight.bold),
                      ),
                      ),
                      SizedBox(height: 12),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '¿No tienes una cuenta',
                      style: TextStyle(color: texto),
                    ),
                    TextButton(
                      onPressed: () {},
                        child: Text(
                          'Registrate',
                          style: TextStyle(
                            color: encabezado, fontWeight: FontWeight.bold),
                        ),
                        ),
                  ],
                )

        ],
        
              )),
        

    );
  }
}