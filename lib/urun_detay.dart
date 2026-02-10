import 'package:flutter/material.dart';

class UrunDetay extends StatefulWidget {
  final String urunAdi;
  final String urunFiyat;
  final String urunResim;

  const UrunDetay({
    super.key,
    required this.urunAdi,
    required this.urunFiyat,
    required this.urunResim,
  });

  @override
  State<UrunDetay> createState() => _UrunDetayState();
}

class _UrunDetayState extends State<UrunDetay> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. ÜST KISIM: RESİM VE GERİ BUTONU
          Stack(
            children: [
              Image.asset(
                widget.urunResim,
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.5,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 50,
                left: 20,
                child: CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.7),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ],
          ),

          // 2. ORTA KISIM: BAŞLIK VE MARKA
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  widget.urunAdi,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 15),
                const Text(
                  "RênasScarf",
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6B705C),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // 3. TAB YAPISI (Açıklama, Özellikler vb.)
          DefaultTabController(
            length: 4,
            child: Expanded(
              child: Column(
                children: [
                  const TabBar(
                    isScrollable: true,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Color(0xFF6B705C),
                    tabs: [
                      Tab(text: "Açıklama"),
                      Tab(text: "Özellikler"),
                      Tab(text: "Soru & Cevap"),
                      Tab(text: "İptal & İade"),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _tabIcerik(
                          "Ürün ile ilgili açıklamalar buraya gelecektir.",
                        ),
                        _tabIcerik(
                          "%100 İpek dokulu, çift taraflı kullanılabilir.",
                        ),
                        _tabIcerik("Henüz soru sorulmamış."),
                        _tabIcerik("14 gün içinde ücretsiz iade hakkı."),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 4. ALT KISIM: FİYAT VE BUTONLAR (Sabit Bar)
          // 4. ALT KISIM: FİYAT VE BUTONLAR
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: BoxDecoration(
              color: Colors.white, // Arka planı tam beyaz yapalım
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Text(
                  widget.urunFiyat,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 15),
                // ŞİMDİ AL BUTONU
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ), // Tam yuvarlak değil, hafif kavisli
                      ),
                    ),
                    child: const Text(
                      "Şimdi al",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // SEPETE EKLE BUTONU
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(
                        0xFF6B705C,
                      ), // Görseldeki zeytin yeşili
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      elevation: 0, // Gölgeyi kaldıralım daha modern durur
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          20,
                        ), // Görseldeki karemsi-yuvarlak yapı
                      ),
                    ),
                    child: const Text(
                      "Sepete Ekle",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Tab içerikleri için yardımcı widget
  Widget _tabIcerik(String metin) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.circle, size: 12, color: Color(0xFF6B705C)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              metin,
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
