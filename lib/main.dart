import 'package:flutter/material.dart';

import 'sistem_kendaraan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kendaraan Listrik',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(
          0xff121212,
        ), // Background aplikasi jadi abu-abu sangat gelap
      ),
      home: const BeritaPage(),
    );
  }
}

class BeritaPage extends StatelessWidget {
  const BeritaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final MobilListrik mobil = MobilListrik(
      'Hyundai Ioniq 5',
      2024,
      'Putih',
      72,
    );

    final MotorListrik motor = MotorListrik('Alva One', 2023, 'Hitam', 5);

    final SepedaListrik sepeda = SepedaListrik('Uwinfly', 2025, 'Merah', 2);

    final List<Map<String, dynamic>> berita = [
      {
        'judul': 'Mobil Listrik',
        'deskripsi': 'Mobil listrik menjadi salah satu kendaraan modern yang menggunakan tenaga baterai.harga nya sangat istimewa yaitu Rp 809.000.000 ',
        'gambar': 'https://www.hyundai.com/content/dam/hyundai/id/id/images/Image-seo/ioniq-5-tampak-depan.jpg',
        'kendaraan': mobil,
      },
      {
        'judul': 'Motor Listrik ',
        'deskripsi': 'Motor listrik dapat digunakan sebagai kendaraan yang praktis dan ramah lingkungan.rentan harga nya 34juta sampai 38juta',
        'gambar':
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvm0ygkSppfRKmCRfUDUIlp81cropGRNT8jtCeDlGdrw&s=10',
        'kendaraan': motor,
      },
      {
        'judul': 'Sepeda Listrik ',
        'deskripsi': 'Sepeda listrik menjadi pilihan kendaraan sederhana dengan menggunakan tenaga baterai.dan rentan harga nya 3juta sampai 7juta paling mahal bisa 24 juta',
        'gambar': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQt2WYap2OIvR-BwDUjW1losETWV98kPCSey6GIqxd-EA&s=10',
        'kendaraan': sepeda,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Berita Terbaru',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.black, // AppBar diganti Hitam
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: berita.length,
        itemBuilder: (context, index) {
          final data = berita[index];
          final KendaraanListrik kendaraan = data['kendaraan'];

          return Card(
            color: const Color(0xff1e1e1e), // Card berlatar gelap
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  data['gambar'],
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data['judul'],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // Teks judul putih
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        data['deskripsi'],
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white70, // Teks deskripsi abu terang
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        height: 36,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.black, // Tombol diganti Hitam
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text(data['judul']),
                                  content: Text(
                                    '${data['deskripsi']}\n\n'
                                    'Informasi Kendaraan:\n'
                                    '${kendaraan.info()}',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: const Text('Tutup'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: const Text(
                            'Lihat Detail',
                            style: TextStyle(fontSize: 12, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
