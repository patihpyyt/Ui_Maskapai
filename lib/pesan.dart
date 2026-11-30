import 'dart:math';
import 'package:flutter/material.dart';
import 'data.dart';
import 'db.dart';
import 'widgets.dart';

const _abu = TextStyle(color: Colors.black54, fontSize: 12);

class CariPage extends StatefulWidget {
  const CariPage({super.key});

  @override
  State<CariPage> createState() => _CariPageState();
}

class _CariPageState extends State<CariPage> {
  String asal = kota[0];
  String tujuan = kota[2];
  DateTime tanggal = DateTime.now().add(const Duration(days: 1));
  int jumlah = 1;

  
  Widget itemKota(BuildContext context, Widget teks, String nilai) {
    return ListTile(
      leading: const Icon(Icons.location_city, color: Color(0xFF1B3A7A)),
      title: teks,
      onTap: () => Navigator.pop(context, nilai),
    );
  }


  void pilihKota(bool isAsal) async {
    String? hasil = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => ListView(
        children: [
          itemKota(context, const Text("Jakarta (CGK)"), "Jakarta (CGK)"),
          itemKota(context, const Text("Surabaya (SUB)"), "Surabaya (SUB)"),
          itemKota(context, const Text("Denpasar (DPS)"), "Denpasar (DPS)"),
          itemKota(context, const Text("Yogyakarta (YIA)"), "Yogyakarta (YIA)"),
          itemKota(context, const Text("Makassar (UPG)"), "Makassar (UPG)"),
          itemKota(context, const Text("Medan (KNO)"), "Medan (KNO)"),
          itemKota(context, const Text("Bandung (BDO)"), "Bandung (BDO)"),
          itemKota(context, const Text("Lombok (LOP)"), "Lombok (LOP)"),
          itemKota(context, const Text("Labuan Bajo (LBJ)"), "Labuan Bajo (LBJ)"),
          itemKota(context, const Text("Manado (MDC)"), "Manado (MDC)"),
        ],
      ),
    );

    if (hasil != null) {
      setState(() {
        if (isAsal) {
          asal = hasil;
        } else {
          tujuan = hasil;
        }
      });
    }
  }

  void pilihTanggal() async {
    DateTime? hasil = await showDatePicker(
      context: context,
      initialDate: tanggal,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (hasil != null) {
      setState(() => tanggal = hasil);
    }
  }

  void tukar() {
    setState(() {
      String temp = asal;
      asal = tujuan;
      tujuan = temp;
    });
  }

  void cari() {
    if (asal == tujuan) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Kota asal dan tujuan tidak boleh sama")),
      );
      return;
    }
    Navigator.pushNamed(context, '/daftar', arguments: {
      'asal': asal,
      'tujuan': tujuan,
      'tanggal': tanggal,
      'jumlah': jumlah,
    });
  }

  Widget kotakKota(Widget label, String isi, bool isAsal) {
    return Expanded(
      child: KartuPutih(
        onTap: () => pilihKota(isAsal),
        padding: 18,
        child: Column(
          children: [
            label,
            Text(kodeKota(isi), style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: Color(0xFF1B3A7A))),
            Text(namaKota(isi), textAlign: TextAlign.center, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(child: Image.asset("assets/image/no.png", width: 275)),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            kotakKota(const Text("Dari", style: TextStyle(color: Colors.black54)), asal, true),
            Container(
              margin: const EdgeInsets.fromLTRB(4, 50, 4, 0),
              decoration: const BoxDecoration(color: Color(0xFF1B3A7A), shape: BoxShape.circle),
              child: IconButton(onPressed: tukar, icon: const Icon(Icons.swap_horiz, color: Colors.white)),
            ),
            kotakKota(const Text("Ke", style: TextStyle(color: Colors.black54)), tujuan, false),
          ],
        ),
        KartuPutih(
          padding: 4,
          child: ListTile(
            leading: const Icon(Icons.calendar_month, color: Color(0xFF1B3A7A)),
            title: Text(formatTanggal(tanggal)),
            trailing: const Icon(Icons.arrow_drop_down),
            onTap: pilihTanggal,
          ),
        ),
        KartuPutih(
          padding: 4,
          child: ListTile(
            leading: const Icon(Icons.person, color: Color(0xFF1B3A7A)),
            title: Text('$jumlah Penumpang'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: jumlah > 1 ? () => setState(() => jumlah--) : null,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                IconButton(
                  onPressed: jumlah < 5 ? () => setState(() => jumlah++) : null,
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        TombolKuning(
          label: const Text("Cari Penerbangan", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          icon: Icons.search,
          onPressed: cari,
        ),
      ],
    );
  }
}


class DaftarPage extends StatelessWidget {
  const DaftarPage({super.key});


  List urutkan(List data, String kunci) {
    List salinan = List.from(data);
    salinan.sort((a, b) => a[kunci].compareTo(b[kunci]));
    return salinan;
  }

  Widget daftarKartu(List data, Map args) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: data.length,
      itemBuilder: (context, i) {
        Map f = data[i];
        int berangkat = f['jam'] * 60;
        int tiba = f['jam'] * 60 + f['durasi'];

        return KartuPutih(
          onTap: () {
            Navigator.pushNamed(context, '/booking', arguments: {
              'penerbangan': f,
              'tanggal': args['tanggal'],
              'jumlah': args['jumlah'],
            });
          },
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: Text(namaKota(f['asal']), style: _abu)),
                  Text(formatDurasi(f['durasi']), style: _abu),
                  Expanded(child: Text(namaKota(f['tujuan']), textAlign: TextAlign.right, style: _abu)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(kodeKota(f['asal']), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
                  const RotatedBox(quarterTurns: 1, child: Icon(Icons.flight, color: Color(0xFF1B3A7A))),
                  Text(kodeKota(f['tujuan']), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text(formatJam(berangkat), style: _abu), Text(formatJam(tiba), style: _abu)],
              ),
              const Divider(height: 24),
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: f['warna'],
                    child: Text(f['kode'], style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 8),
                  Text(f['maskapai'], style: const TextStyle(fontWeight: FontWeight.w600)),
                  const Spacer(),
                  Text(rupiah(f['harga']), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Map args = ModalRoute.of(context)!.settings.arguments as Map;
    List semua = buatPenerbangan(args['asal'], args['tujuan']);

    return DefaultTabController(
      length: 3,
      child: SkyBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Column(
              children: [
                Text('${namaKota(args['asal'])} → ${namaKota(args['tujuan'])}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text('${formatTanggal(args['tanggal'])} · ${args['jumlah']} penumpang',
                    style: const TextStyle(fontSize: 12, color: Colors.white70)),
              ],
            ),
            centerTitle: true,
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            scrolledUnderElevation: 0,
            bottom: const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              indicatorColor: Colors.white,
              dividerColor: Colors.transparent,
              tabs: [
                Tab(child: Text("Terpagi")),
                Tab(child: Text("Termurah")),
                Tab(child: Text("Tercepat")),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              daftarKartu(urutkan(semua, 'jam'), args),
              daftarKartu(urutkan(semua, 'harga'), args),
              daftarKartu(urutkan(semua, 'durasi'), args),
            ],
          ),
        ),
      ),
    );
  }
}


class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final formKey = GlobalKey<FormState>();
  final namaC = TextEditingController();
  final nikC = TextEditingController();
  final hpC = TextEditingController();
  String kelas = 'Ekonomi';

  bool _terisi = false;

  void pesan(Map args) async {
    if (!formKey.currentState!.validate()) return;

  
    Map? lama = args['tiket'];
    if (lama != null) {
      Map<String, dynamic> baru = Map<String, dynamic>.from(lama);
      baru['nama'] = namaC.text;
      baru['nik'] = nikC.text;
      baru['hp'] = hpC.text;
      baru['kelas'] = kelas;

      await DB.update(baru);
      if (!mounted) return;

      final messenger = ScaffoldMessenger.of(context);
      Navigator.pop(context, true);
      messenger.showSnackBar(
        const SnackBar(content: Text("Tiket berhasil diperbarui")),
      );
      return;
    }

  
    Random acak = Random();
    Map<String, dynamic> tiket = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'penerbangan': args['penerbangan'],
      'nama': namaC.text,
      'nik': nikC.text,
      'hp': hpC.text,
      'tanggal': formatTanggal(args['tanggal']),
      'kelas': kelas,
      'jumlah': args['jumlah'],
      'kursi': '${acak.nextInt(30) + 1}${'ABCDEF'[acak.nextInt(6)]}',
      'gate': '${acak.nextInt(20) + 1}',
    };
    await DB.simpan(tiket);
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 48),
        title: const Text("Pemesanan Berhasil"),
        content: const Text("Tiket kamu tersimpan di menu Tiket Saya."),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/pass', arguments: tiket);
            },
            child: const Text("Lihat Boarding Pass"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Map args = ModalRoute.of(context)!.settings.arguments as Map;
    Map f = args['penerbangan'];

    Map? lama = args['tiket'];
    bool edit = lama != null;
    if (lama != null && !_terisi) {
      namaC.text = lama['nama'] ?? '';
      nikC.text = lama['nik'] ?? '';
      hpC.text = lama['hp'] ?? '';
      kelas = lama['kelas'] ?? 'Ekonomi';
      _terisi = true;
    }
    String tanggalTeks = lama != null ? lama['tanggal'] : formatTanggal(args['tanggal']);
    int jumlah = lama != null ? ((lama['jumlah'] as int?) ?? 1) : args['jumlah'];
    int total = f['harga'] * jumlah * (kelas == 'Bisnis' ? 2 : 1);

    return SkyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(edit ? "Edit Pemesanan" : "Detail Pemesanan", style: const TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            KartuPutih(
              padding: 6,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: f['warna'],
                  child: Text(f['kode'], style: const TextStyle(color: Colors.white)),
                ),
                title: Text(f['maskapai'], style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                  '${kodeKota(f['asal'])} → ${kodeKota(f['tujuan'])}\n'
                  '$tanggalTeks · ${formatJam(f['jam'] * 60)} · $jumlah penumpang',
                ),
                isThreeLine: true,
              ),
            ),
            KartuPutih(
              padding: 18,
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: namaC,
                      decoration: hiasan(const Text("Nama penumpang"), Icons.person),
                      validator: (v) => v!.trim().isEmpty ? 'Nama wajib diisi' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: nikC,
                      keyboardType: TextInputType.number,
                      decoration: hiasan(const Text("NIK (16 digit)"), Icons.badge),
                      validator: (v) => RegExp(r'^[0-9]{16}$').hasMatch(v!) ? null : 'NIK harus 16 digit angka',
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: hpC,
                      keyboardType: TextInputType.phone,
                      decoration: hiasan(const Text("No. HP"), Icons.phone),
                      validator: (v) => (v!.length < 10 || v.length > 13 || !v.startsWith('08'))
                          ? 'No. HP 10-13 digit, diawali 08'
                          : null,
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: kelas,
                      decoration: hiasan(const Text("Kelas"), Icons.airline_seat_recline_normal),
                      items: const [
                        DropdownMenuItem(value: 'Ekonomi', child: Text("Ekonomi")),
                        DropdownMenuItem(value: 'Bisnis', child: Text("Bisnis (2x harga)")),
                      ],
                      onChanged: (v) => setState(() => kelas = v!),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text("Total"),
                        const Spacer(),
                        Text(rupiah(total), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TombolKuning(
                      label: Text(edit ? "Simpan Perubahan" : "Pesan Sekarang", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      icon: Icons.check,
                      onPressed: () => pesan(args),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class PassPage extends StatelessWidget {
  const PassPage({super.key});

  Widget baris(Widget label, String isi) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          label,
          const Spacer(),
          Text(isi, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Map tiket = ModalRoute.of(context)!.settings.arguments as Map;
    Map f = tiket['penerbangan'];

    return SkyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("Boarding Pass", style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            KartuPutih(
              padding: 20,
              child: Column(
                children: [
                  Row(
                    children: [
                      Hero(
                        tag: 'logo-${tiket['id']}',
                        child: CircleAvatar(
                          backgroundColor: f['warna'],
                          child: Text(f['kode'], style: const TextStyle(color: Colors.white)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(f['maskapai'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(kodeKota(f['asal']), style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w800)),
                      const RotatedBox(quarterTurns: 1, child: Icon(Icons.flight, color: Color(0xFF1B3A7A), size: 32)),
                      Text(kodeKota(f['tujuan']), style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const Divider(height: 30),
                  baris(const Text("Penumpang", style: TextStyle(color: Colors.black54)), tiket['nama']),
                  baris(const Text("Tanggal", style: TextStyle(color: Colors.black54)), tiket['tanggal']),
                  baris(const Text("Jam", style: TextStyle(color: Colors.black54)), formatJam(f['jam'] * 60)),
                  baris(const Text("Kelas", style: TextStyle(color: Colors.black54)), tiket['kelas']),
                  baris(const Text("Kursi", style: TextStyle(color: Colors.black54)), tiket['kursi']),
                  baris(const Text("Gate", style: TextStyle(color: Colors.black54)), tiket['gate']),
                  const SizedBox(height: 16),
                  TombolKuning(
                    label: const Text("Download", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    icon: Icons.download,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Boarding pass disimpan")),
                      );
                    },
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