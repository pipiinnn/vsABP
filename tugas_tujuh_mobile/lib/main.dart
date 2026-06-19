import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Kopi',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ==========================================
// DATA DUMMY
// ==========================================
final List<Map<String, String>> dataKopi = [
  {
    'title': 'Espresso',
    'short_desc': 'Kopi murni pekat dan kuat.',
    'desc': 'Espresso adalah minuman kopi yang diseduh dengan mengekstraksi biji kopi yang sudah digiling dengan air panas di bawah tekanan tinggi. Rasanya sangat pekat.',
    'image': 'https://images.unsplash.com/photo-1510591509098-f4fdc6d0ff04?w=500&q=80',
  },
  {
    'title': 'Cappuccino',
    'short_desc': 'Paduan espresso, susu, dan busa.',
    'desc': 'Cappuccino adalah minuman khas Italia yang dibuat dari espresso dan susu kukus dengan busa susu tebal di atasnya. Sangat cocok dinikmati pagi hari.',
    'image': 'https://images.unsplash.com/photo-1534778101976-62847782c213?w=500&q=80',
  },
  {
    'title': 'Caffe Latte',
    'short_desc': 'Kopi lembut dengan dominasi susu.',
    'desc': 'Caffe Latte secara harfiah berarti kopi susu. Minuman ini terdiri dari sepertiga espresso dan dua pertiga susu kukus, dengan sedikit busa di atasnya.',
    'image': 'https://images.unsplash.com/photo-1570968915860-54d5c301fa9f?w=500&q=80',
  },
];

// ==========================================
// HALAMAN UTAMA (Home Page)
// ==========================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Kopi Kita'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      // Memenuhi syarat: ListView
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: dataKopi.length,
        itemBuilder: (context, index) {
          final kopi = dataKopi[index];
          
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            // Memenuhi syarat: Navigasi menggunakan Navigator
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(itemData: kopi),
                  ),
                );
              },
              // Memenuhi syarat: Container, Row, Column, Gambar, Judul, Deskripsi
              child: Container(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Gambar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        kopi['image']!,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Judul dan Deskripsi Singkat
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            kopi['title']!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            kopi['short_desc']!,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==========================================
// HALAMAN DETAIL (Detail Page)
// ==========================================
class DetailPage extends StatefulWidget {
  final Map<String, String> itemData;

  const DetailPage({super.key, required this.itemData});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  // Controller untuk TextField
  final TextEditingController _nameController = TextEditingController();

  // Memenuhi syarat: Menampilkan SnackBar
  void _submitForm() {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama pemesan tidak boleh kosong!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pesanan ${widget.itemData['title']} untuk ${_nameController.text} berhasil dicatat!'),
        backgroundColor: Colors.green,
      ),
    );
    
    // Kosongkan field setelah submit
    _nameController.clear();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail ${widget.itemData['title']}'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Besar
            Image.network(
              widget.itemData['image']!,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            
            // Detail Deskripsi
            Container(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.itemData['title']!,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.itemData['desc']!,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  
                  const Divider(height: 40, thickness: 2),
                  
                  // Memenuhi syarat: Form Sederhana (TextField dan Button)
                  const Text(
                    'Pesan Minuman Ini',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Masukkan Nama Anda',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: _submitForm,
                      child: const Text('PESAN SEKARANG', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}