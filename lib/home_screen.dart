import 'package:flutter/material.dart';
import 'package:tugaspratikum5/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar produk
final List<Map<String, dynamic>> products = [
  {
    "title": "Smartphone Poco X7 Pro 5G",
    "image": "assets/images/poco.webp",
    "description": 
        "Poco X7 Pro 5G adalah smartphone terbaru dari Poco yang dirilis pada Januari 2025. Ponsel ini dilengkapi dengan chipset Dimensity 8400 Ultra, yang menawarkan performa tinggi dan efisiensi energi. Dengan RAM 12 GB dan memori penyimpanan 512 GB, Poco X7 Pro 5G siap untuk multitasking dan gaming berat. "
  },
  {
    "title": "Smartphone Tecno Camon 40 Pro",
    "image": "assets/images/tecno.webp",
    "description": 
        "Tecno Camon 40 Pro 5G adalah smartphone terbaru yang dirilis di MWC 2025 Barcelona. Ponsel ini menawarkan desain minimalis dengan pola estetik dan sertifikasi ketahanan air mumpuni. Dengan layar AMOLED melengkung berukuran 6,78 inci, Tecno Camon 40 Pro 5G menawarkan tampilan yang tajam dan responsif, ideal untuk bermain game, menonton video, atau menjelajahi media sosial. Chipset MediaTek Dimensity 7300 Ultimate berfabrikasi 4nm menjamin kinerja yang lancar untuk multitasking, gaming, hingga penggunaan aplikasi berat. Kamera belakang ganda terdiri dari sensor utama 50 MP dengan Optical Image Stabilization (OIS) dan kamera ultrawide 8 MP, serta dukungan HDR dan panorama untuk pengambilan gambar yang lebih fleksibel. "
  },
  {
    "title": "Laptop ROG Strix G16",
    "image": "assets/images/rog.webp",
    "description": 
        "ROG Strix G16 (2025) G615 adalah laptop gaming premium yang dirancang untuk para gamer profesional, konten kreator, dan pengguna yang menginginkan performa tinggi dalam satu perangkat portabel. Laptop ini menawarkan kombinasi ASUS ROG Strix G16 G614 specs yang canggih, seperti prosesor Intel Core i9 atau AMD Ryzen 9, GPU NVIDIA RTX 40 series, dan layar ROG Nebula 2.5K 240Hz. Dengan harga yang bervariasi, ASUS ROG Strix G16 G614 menjadi pilihan menarik di pasar Indonesia. "
  },
  {
    "title": "Televisie Samsung 55 inch",
    "image": "assets/images/tv ss.webp",
    "description": 
        "Samsung 55 inch TV menawarkan berbagai pilihan dengan teknologi layar QLED resolusi TV Full HD hingga 8K, serta sistem Super Smart TV yang mendukung hiburan, lifestyle, dan gaming. TV ini dilengkapi dengan fitur-fitur canggih seperti AI upscaling, HDR10+, dan Q-Symphony untuk menjamin kualitas gambar dan audio yang optimal. Dengan resolusi 3480 x 2160 pixels, Samsung 55 inch TV dapat menampilkan konten dengan detail yang lebih halus dan warna yang lebih terang. "
  },
  {
    "title": "Smartphone Samsung 25 Ultra",
    "image": "assets/images/samsung.webp",
    "description": 
        "Samsung Galaxy S25 Ultra adalah smartphone flagship terbaru yang dirilis pada Januari 2025. Dikenal dengan desain yang ramping dan bodi titanium grade 2, Galaxy S25 Ultra menawarkan kekuatan dan ketahanan. Kamera ultrawide 50 MP dan sistem kamera 200 MP memberikan kualitas gambar yang luar biasa. "
  },
];


    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Produk Kami",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(products[index]["title"]),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      productTitle: products[index]["title"],
                      productImage: products[index]["image"],
                      productDescription: products[index]["description"],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
