import 'package:flutter/material.dart';

void main() {
  runApp(const PraktikumApp());
}

class PraktikumApp extends StatelessWidget {
  const PraktikumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 2 Praktikum',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PraktikumPage(),
    );
  }
}

class PraktikumPage extends StatefulWidget {
  const PraktikumPage({super.key});

  @override
  State<PraktikumPage> createState() => _PraktikumPageState();
}

class _PraktikumPageState extends State<PraktikumPage> {
  bool _showImage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praktikum Tugas 2')),
      body: Column(
        children: [
          const Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Text(
                'Flutter adalah framework yang digunakan untuk membuat aplikasi mobile, web, dan desktop dari satu basis kode. Pada praktikum ini, aplikasi dibuat dengan struktur sederhana agar konsep dasar widget dapat terlihat jelas. Penggunaan MaterialApp, Scaffold, AppBar, dan body menjadi fondasi utama untuk menyusun tampilan aplikasi.\n\n'
                'Bagian teks panjang ini ditempatkan di dalam SingleChildScrollView supaya pengguna dapat menggulir isi ketika teks melebihi tinggi layar. Widget Expanded membantu area scroll mengisi ruang kosong pada Column tanpa membuat layout keluar dari batas layar. Dengan begitu, tampilan tetap rapi pada ukuran layar yang berbeda.\n\n'
                'Layout Column digunakan untuk menyusun elemen secara vertikal, mulai dari teks panjang, area gambar atau warna, hingga tombol aksi di bagian bawah. Setiap bagian diberi jarak dan padding agar mudah dibaca serta tidak terlihat terlalu rapat. Susunan seperti ini sering digunakan pada halaman praktikum karena alurnya mudah dipahami.\n\n'
                'Layout Row digunakan pada bagian tombol agar dua tombol tampil sejajar secara horizontal. Tombol pertama berfungsi mengubah tampilan area tengah dari background warna abu-abu menjadi gambar asset, lalu dapat dikembalikan lagi ke tampilan warna. Tombol kedua menampilkan pesan singkat menggunakan SnackBar saat ditekan oleh pengguna.\n\n'
                'State pada Flutter memungkinkan tampilan berubah ketika data di dalam widget berubah. Pada contoh ini, variabel _showImage menjadi penentu apakah aplikasi menampilkan teks Warna Background atau gambar dari folder assets. Perubahan nilai dilakukan melalui setState sehingga Flutter membangun ulang tampilan sesuai kondisi terbaru.\n\n'
                'Asset gambar didaftarkan pada file pubspec.yaml agar dapat dipanggil melalui Image.asset. Untuk sementara, gambar yang digunakan adalah flutter_logo.png di dalam folder assets. Nantinya gambar tersebut dapat diganti dengan foto khas daerah tanpa perlu mengubah struktur kode utama selama nama file dan lokasinya tetap sama.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
          Container(
            height: 200,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _showImage ? Colors.transparent : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(8),
            ),
            child: _showImage
                ? Image.asset(
                    'assets/flutter_logo.png',
                    fit: BoxFit.contain,
                  )
                : const Center(
                    child: Text(
                      'Warna Background',
                      style: TextStyle(fontSize: 18, color: Colors.black54),
                    ),
                  ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _showImage = !_showImage;
                    });
                  },
                  child: Text(
                    _showImage ? 'Kembali ke Warna' : 'Tampilkan Gambar',
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Tombol lain ditekan!'),
                      ),
                    );
                  },
                  child: const Text('Tombol Lain'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
