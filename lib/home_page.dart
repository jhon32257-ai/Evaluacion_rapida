import 'package:evaluacion_rapida/snackbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Inicio de sesión", style: TextStyle(fontSize: 34)),
        backgroundColor: Colors.cyanAccent,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: "Correo electronico",
                hintText: "ejemplo@gmail.com",
                icon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: "Contraseña:",
                icon: Icon(Icons.lock),
              ),
              obscureText: true,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              CustomSnackBar.show(
                context: context,
                message: "Iniciando sesión",
              );
            },
            child: Text(
              "Iniciar sesión",
              style: TextStyle(color: Colors.black87),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
