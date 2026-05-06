import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil Mahasiswa',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil Mahasiswa"),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.purple],
                ),
              ),
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(
                      'assets/images/foto.jpg'
                    ),
                  ),
                  SizedBox(height: 10),
                  Text("Meita Tira Larasati",
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                  Text("2024160023",
                      style: TextStyle(color: Colors.white70)),
                  Text("D3 Manajemen Informatika",
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                StatItem(title: "IPK", value: "3.7"),
                StatItem(title: "SKS", value: "67"),
                StatItem(title: "Semester", value: "4"),
              ],
            ),

            const SizedBox(height: 20),

            const Wrap(
              spacing: 10,
              children: [
                Chip(label: Text("Flutter")),
                Chip(label: Text("Dart")),
                Chip(label: Text("MySQL")),
                Chip(label: Text("Git")),
                Chip(label: Text("Figma")),
              ],
            ),

            const ListTile(
              leading: Icon(Icons.email),
              title: Text("meitatirala@gmail.com"),
            ),
            const ListTile(
              leading: Icon(Icons.phone),
              title: Text("081290741037"),
            ),
            const ListTile(
              leading: Icon(Icons.location_on),
              title: Text("Wonosobo"),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Edit Profil"),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text("Bagikan"),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Keluar",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.chat),
      ),
    );
  }
}

class StatItem extends StatelessWidget {
  final String title;
  final String value;

  const StatItem({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(title),
      ],
    );
  }
}