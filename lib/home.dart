import 'package:flutter/material.dart';
import 'data.dart';
import 'widgets.dart';

class HomePage extends StatelessWidget {
  final Function(int) pindah;
  const HomePage({super.key, required this.pindah});

  
  void bukaDialog(BuildContext context, Widget judul, Widget isi, String kotaTujuan) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: judul,
          content: isi,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Tutup"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/daftar', arguments: {
                  'asal': kota[0],
                  'tujuan': kotaTujuan,
                  'tanggal': DateTime.now().add(const Duration(days: 1)),
                  'jumlah': 1,
                });
              },
              child: const Text("Cari Tiket"),
            ),
          ],
        );
      },
    );
  }

  void bukaBantuan(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Bantuan"),
          content: const Text("Cari penerbangan di menu Cari, isi data penumpang, lalu boarding pass tersimpan di menu Tiket."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Mengerti"),
            ),
          ],
        );
      },
    );
  }

  Widget menuKecil(IconData icon, Widget teks, VoidCallback aksi) {
    return Expanded(
      child: GestureDetector(
        onTap: aksi,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))],
          ),
          child: Column(
            children: [
              Icon(icon, color: Color(0xFF1B3A7A)),
              const SizedBox(height: 6),
              teks,
            ],
          ),
        ),
      ),
    );
  }

  
  Widget kartuDestinasi(
    BuildContext context,
    String gambar,
    String kotaTujuan,
    Widget nama,
    Widget info,
    Widget dialogJudul,
    Widget dialogIsi,
  ) {
    return SizedBox(
      width: 280,
      child: Card(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: InkWell(
          onTap: () => bukaDialog(context, dialogJudul, dialogIsi, kotaTujuan),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    gambar,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 80,
                        height: 80,
                        color: const Color.fromARGB(255, 236, 237, 238),
                        child: const Icon(Icons.image_not_supported, color: Colors.white),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      nama,
                      info,
                      const Text("Lihat Detail ↗", style: TextStyle(fontSize: 12, color: Color(0xFF1B3A7A), fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Halo, Selamat Datang",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              Center(child: Image.asset("assets/image/no.png", width: 325)),
              Text(
                "Temukan Penerbangan,\nJelajahi Indonesia",
                style: TextStyle(color: Colors.white, fontSize: 30, height: 1.15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        Container(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 90),
          decoration: const BoxDecoration(
            color: Color(0xFFEFF3FB),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  menuKecil(Icons.flight, const Text("Cari", style: TextStyle(fontSize: 12)), () => pindah(1)),
                  menuKecil(Icons.confirmation_number, const Text("Tiket", style: TextStyle(fontSize: 12)), () => pindah(2)),
                  menuKecil(Icons.person, const Text("Profil", style: TextStyle(fontSize: 12)), () => pindah(3)),
                  menuKecil(Icons.help_outline, const Text("Bantuan", style: TextStyle(fontSize: 12)), () => bukaBantuan(context)),
                ],
              ),
              const SizedBox(height: 20),
              const Text("Destinasi Populer", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

          
              SizedBox(
                height: 125,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    kartuDestinasi(
                      context,
                      "assets/image/bali.png",
                      "Denpasar (DPS)",
                      const Text("Bali", style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text("Pulau dewata dengan pantai, pura, dan sawah terasering.", maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.black54)),
                      const Text("Bali"),
                      const Text("Pulau dewata dengan pantai, pura, dan sawah terasering."),
                    ),
                    kartuDestinasi(
                      context,
                      "assets/image/yog.png",
                      "Yogyakarta (YIA)",
                      const Text("Yogyakarta", style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text("Kota budaya: Keraton, Malioboro, dan Candi Prambanan.", maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.black54)),
                      const Text("Yogyakarta"),
                      const Text("Kota budaya: Keraton, Malioboro, dan Candi Prambanan."),
                    ),
                    kartuDestinasi(
                      context,
                      "assets/image/bajo.png",
                      "Labuan Bajo (LBJ)",
                      const Text("Labuan Bajo", style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text("Gerbang Taman Nasional Komodo dan pulau-pulau eksotis.", maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.black54)),
                      const Text("Labuan Bajo"),
                      const Text("Gerbang Taman Nasional Komodo dan pulau-pulau eksotis."),
                    ),
                    kartuDestinasi(
                      context,
                      "assets/image/lombok.png",
                      "Lombok (LOP)",
                      const Text("Lombok", style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text("Pantai Kuta, Gili, dan pendakian Gunung Rinjani.", maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.black54)),
                      const Text("Lombok"),
                      const Text("Pantai Kuta, Gili, dan pendakian Gunung Rinjani."),
                    ),
                    kartuDestinasi(
                      context,
                      "assets/image/maka.png",
                      "Makassar (UPG)",
                      const Text("Makassar", style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text("Kota pantai dengan kuliner coto dan Pantai Losari.", maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.black54)),
                      const Text("Makassar"),
                      const Text("Kota pantai dengan kuliner coto dan Pantai Losari."),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              const Text("Info Penerbangan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const KartuPutih(
                padding: 6,
                child: ListTile(
                  leading: Icon(Icons.access_time, color: Color(0xFF1B3A7A), size: 30),
                  title: Text("Check-in", style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Buka 2 jam sebelum berangkat, tutup 45 menit sebelumnya."),
                ),
              ),
              const KartuPutih(
                padding: 6,
                child: ListTile(
                  leading: Icon(Icons.luggage, color: Color(0xFF1B3A7A), size: 30),
                  title: Text("Bagasi", style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Kabin maksimal 7 kg. Bagasi tercatat sesuai kelas tiket."),
                ),
              ),
              const KartuPutih(
                padding: 6,
                child: ListTile(
                  leading: Icon(Icons.badge, color: Color(0xFF1B3A7A), size: 30),
                  title: Text("Dokumen", style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Bawa KTP asli yang sama dengan nama di tiket."),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
