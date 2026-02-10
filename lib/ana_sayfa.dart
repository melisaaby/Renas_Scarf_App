import 'package:flutter/material.dart';
import 'urun_detay.dart';
// NOT: Login sayfanızın dosya adı farklıysa burayı güncelleyin
// import 'login_sayfasi.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  final PageController _sliderController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: Drawer(
        child: Column(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF6B705C)),
              child: Center(
                child: Text(
                  'Kategoriler',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            _kategoriSatiri(Icons.grid_view, "Tüm Ürünler"),
            _kategoriSatiri(Icons.checkroom, "Eşarplar"),
            _kategoriSatiri(Icons.style, "Şallar"),
            const Spacer(), // Aradaki boşluğu doldurur, çıkış butonunu en alta iter
            const Divider(),
            _kategoriSatiri(Icons.info_outline, "Hakkımızda"),

            // --- GİRİŞ EKRANINA DÖN / ÇIKIŞ BUTONU ---
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.redAccent),
              title: const Text(
                "Giriş Ekranına Dön",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                // Bu kod arkadaki tüm sayfaları siler ve en başa döner
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/logo.png'),
        ),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Ara...',
              prefixIcon: Icon(Icons.search, color: Colors.black, size: 20),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 8),
            ),
          ),
        ),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 220,
                  child: PageView(
                    controller: _sliderController,
                    children: [
                      _sliderResmi(
                        'assets/img/Sliders/renasslider1.jpg',
                        "DÜZ PREMIUM",
                        "Çift taraflı kurtarıcı.",
                      ),
                      _sliderResmi(
                        'assets/img/Sliders/renasslider2.jpg',
                        "YENİ SEZON",
                        "Şıklığınızı tamamlayın.",
                      ),
                      _sliderResmi(
                        'assets/img/Sliders/renasslider3.jpg',
                        "İPEK DOKU",
                        "Zarif ve yumuşak.",
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.5),
                    child: IconButton(
                      icon: const Icon(Icons.chevron_left, color: Colors.black),
                      onPressed: () => _sliderController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(0.5),
                    child: IconButton(
                      icon: const Icon(
                        Icons.chevron_right,
                        color: Colors.black,
                      ),
                      onPressed: () => _sliderController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Text(
                "Top Products Category",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: _urunKarti(
                      context,
                      "Bohemian Breeze",
                      "539.0 TL",
                      "assets/img/Products/products1.jpg",
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _urunKarti(
                      context,
                      "İnce Pamuk Vual",
                      "450.0 TL",
                      "assets/img/Products/products2.jpg",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Other users' favorite products",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                children: [
                  _kucukUrunKarti(
                    context,
                    "Siyah İpek",
                    "490.0 TL",
                    'assets/img/Products/products3.jpg',
                  ),
                  _kucukUrunKarti(
                    context,
                    "Karamel Şal",
                    "420.0 TL",
                    'assets/img/Products/products4.jpg',
                  ),
                  _kucukUrunKarti(
                    context,
                    "Zeytin Yeşili",
                    "510.0 TL",
                    'assets/img/Sliders/renasslider2.jpg',
                  ),
                  _kucukUrunKarti(
                    context,
                    "Vual Eşarp",
                    "380.0 TL",
                    'assets/img/Sliders/renasslider3.jpg',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ""),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_basket_outlined),
            label: "",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: ""),
        ],
      ),
    );
  }

  Widget _sliderResmi(String path, String baslik, String altBaslik) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            colors: [Colors.black.withOpacity(0.4), Colors.transparent],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              baslik,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              altBaslik,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _urunKarti(
    BuildContext context,
    String isim,
    String fiyat,
    String path,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                UrunDetay(urunAdi: isim, urunFiyat: fiyat, urunResim: path),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 0.8,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  image: AssetImage(path),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isim,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          Text(fiyat, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _kucukUrunKarti(
    BuildContext context,
    String isim,
    String fiyat,
    String path,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                UrunDetay(urunAdi: isim, urunFiyat: fiyat, urunResim: path),
          ),
        );
      },
      child: Container(
        width: 90,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
        ),
      ),
    );
  }

  Widget _kategoriSatiri(IconData ikon, String baslik) {
    return ListTile(
      leading: Icon(ikon, color: const Color(0xFF6B705C)),
      title: Text(baslik),
      onTap: () {},
    );
  }
}
