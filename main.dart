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
      // Menggunakan font yang bersih untuk kesan modern
      theme: ThemeData(fontFamily: 'Sans-Serif'),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Definisi Warna Tema Soft & Pink
    const Color primaryPink = Color(0xFFF8BBD0); // Soft Pink
    const Color darkPink = Color(0xFFF06292);    // Accent Pink
    const Color bgColor = Color(0xFFFAFAFA);     // Off White/Greyish
    const Color cardColor = Color(0xFFFF80AB);   // Main Card Pink

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Halo, Budi!", style: TextStyle(color: Colors.grey, fontSize: 16)),
                      Text("Selamat Pagi", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 25,
                    backgroundColor: primaryPink,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
            ),

            // Soft Pink Balance Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(24),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [cardColor, Color(0xFFFF99BB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: cardColor.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: Column(
                children: [
                  const Text("Total Saldo Anda", style: TextStyle(color: Colors.whiteEms, fontSize: 16)),
                  const SizedBox(height: 8),
                  const Text("Rp 12.450.000", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSummary(Icons.south_west, "Pemasukan", "Rp 15jt"),
                      _buildSummary(Icons.north_east, "Pengeluaran", "Rp 2,5jt"),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Grid Menu dengan warna pastel yang berbeda
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildMenuItem(Icons.account_balance_wallet_rounded, "Dompet", const Color(0xFFFCE4EC), darkPink),
                  _buildMenuItem(Icons.insert_chart_rounded, "Laporan", const Color(0xFFF3E5F5), Colors.purple.shade300),
                  _buildMenuItem(Icons.receipt_long_rounded, "Tagihan", const Color(0xFFFFF3E0), Colors.orange.shade300),
                  _buildMenuItem(Icons.apps_rounded, "Lainnya", const Color(0xFFE0F2F1), Colors.teal.shade300),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Transaction List
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 25),
                    const Text("Transaksi Terakhir", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4A4A4A))),
                    const SizedBox(height: 15),
                    Expanded(
                      child: ListView(
                        physics: const BouncingScrollPhysics(),
                        children: [
                          _buildTransactionItem(Icons.shopping_basket_rounded, "Belanja Mingguan", "Makan & Minum", "- Rp 250.000", Colors.orange.shade300, false),
                          _buildTransactionItem(Icons.account_balance_wallet_rounded, "Gaji Bulanan", "Pendapatan Utama", "+ Rp 10.000.000", Colors.green.shade300, true),
                          _buildTransactionItem(Icons.electric_bolt_rounded, "Internet & Listrik", "Tagihan Rutin", "- Rp 450.000", Colors.blue.shade300, false),
                          _buildTransactionItem(Icons.confirmation_number_rounded, "Nonton Bioskop", "Hiburan", "- Rp 100.000", darkPink, false),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFF2D3436), // Warna gelap netral agar kontras
        elevation: 4,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text("Catat Transaksi", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _buildSummary(IconData icon, String label, String amount) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.whiteEE, fontSize: 12)),
            Text(amount, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
          ],
        )
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, Color bgColor, Color iconColor) {
    return Column(
      children: [
        Container(
          height: 65,
          width: 65,
          decoration: BoxDecoration(
            color: bgColor, 
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(icon, color: iconColor, size: 28),
        ),
        const SizedBox(height: 10),
        Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.grey.shade700)),
      ],
    );
  }

  Widget _buildTransactionItem(IconData icon, String title, String subTitle, String amount, Color iconColor, bool isPositive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(color: iconColor.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF4A4A4A))),
                const SizedBox(height: 2),
                Text(subTitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: isPositive ? Colors.green.shade400 : Colors.red.shade400,
            ),
          ),
        ],
      ),
    );
  }
}