import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Home(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.only(top: 5.0, bottom: 5.0, left: 5.0, right: 5.0),
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
                image: DecorationImage(
                  image: AssetImage('images/header.jpg'),
                  fit: BoxFit.cover
                )
                
              ),
              child: Text('Opciones', style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold
              ), ),
              
            ),
            ListTile(
              title: Text('Inicio'),
              leading: Icon( Icons.home),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Principal()));
              },
            ),
            ListTile(
              title: Text('Cuenta'),
              leading: Icon(Icons.person),
              onTap: null,
            ),
            ListTile(
              title: Text('Buscar'),
              leading: Icon(Icons.search),
              onTap: null,
            ),
            ListTile(
              title: Text('Ajustes'),
              leading: Icon(Icons.settings),
              onTap: null,
            ),
            ListTile(
              title: Text('Salir'),
              leading: Icon(Icons.exit_to_app),
              onTap: null,
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text('Menú lateral (Drawer)'),
      ),
      body: const Center(
        child: Text('Hello World'),
      ),
    );
  }
}

class Principal extends StatelessWidget {
  const Principal({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina Principal al dar clic en Home'),
      ),
      body: const Center(
        child: Text('Bienvenido a la pagina principal'),
      ),
    );
  }
}