import 'package:flutter/material.dart';
import 'package:tugas8/model.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized;
  runApp(
    ChangeNotifierProvider(
      create: (context) => Tema(),
      child: MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Tema>(
      builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(useMaterial3: true), //Mode Terang
          darkTheme: ThemeData.dark(useMaterial3: true), //Mode Gelap
          themeMode: value.tema, //Pengatur Mode
          home: Homepages(),
        );
      },
    );
  }
}

class Homepages extends StatelessWidget {
  Homepages({super.key});

final TextEditingController user = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final pro = Provider.of<Tema>(context);

    user.text = pro.namaUser;
    
    return Scaffold(
      appBar: AppBar(
        title: Text("Pengaturan Ganti Tema"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: user,
              decoration: InputDecoration(
                labelText: "Masukkan Nama Pengguna",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                final pr = Provider.of<Tema>(context, listen: false);
                pr.simpanNama(user.text);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Nama berhasil disimpan!")),
                );
              },
              child: Text("Simpan Nama"),
            ),

            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Tema Gelap"),
                const SizedBox(width: 10),
                Switch(
                  value: pro.temaGelap,
                  onChanged: (value) {
                    final pr = Provider.of<Tema>(context, listen: false);
                    pr.saklar(value);
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            if (pro.namaUser.isNotEmpty)
              Text(
                "Selamat datang, ${pro.namaUser}!",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}
