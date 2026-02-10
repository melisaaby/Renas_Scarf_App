import 'package:flutter/material.dart';
import 'ana_sayfa.dart'; // Bir sonraki adımda bu dosyayı oluşturacağız

class GirisEkrani extends StatelessWidget {
  const GirisEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            children: [
              const SizedBox(height: 80),

              // LOGO ALANI
              // assets/logo.png dosyasını okumaya çalışır
              Image.asset(
                'assets/logo.png',
                height: 120,
                errorBuilder: (context, error, stackTrace) {
                  // Logo dosyası bulunamazsa buradaki ikonu gösterir (Uygulama çökmez)
                  return const Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 100,
                    color: Color.fromARGB(255, 231, 231, 230),
                  );
                },
              ),

              const SizedBox(height: 20),
              const Text(
                "",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  color: Color(0xFF6B705C),
                ),
              ),

              const SizedBox(height: 60),
              const Text(
                "Create an account",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Enter your email to sign up for this app",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              // OR Çizgisi
              Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text("or"),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 30),

              // E-posta Girişi
              TextField(
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: "email@domain.com",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),

              const SizedBox(height: 20),

              // Continue Butonu
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    // Butona basınca Ana Sayfa'ya gider
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AnaSayfa()),
                    );
                  },
                  child: const Text(
                    "Continue",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const Text(
                "Travel Entry",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),

              const SizedBox(height: 40),
              const Text(
                "By clicking continue, you agree to our Terms of Service and Privacy Policy",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
