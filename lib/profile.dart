import 'package:flutter/material.dart';
import 'data.dart';
import 'db.dart';
import 'widgets.dart';

class TiketPage extends StatefulWidget {
  const TiketPage({super.key});

  @override
  State<TiketPage> createState() => _TiketPageState();
}

class _TiketPageState extends State<TiketPage> {
  late Future<List<Map<String, dynamic>>> semuaTiket;

  @override
  void initState() {
    super.initState();
    semuaTiket = DB.ambilSemua();
  }

  void muatUlang() {
    setState(() {
      semuaTiket = DB.ambilSemua();
    });
  }

  Future<void> ubah(Map<String, dynamic> t) async {
    final hasil = await Navigator.pushNamed(context, '/booking', arguments: {
      'penerbangan': t['penerbangan'],
      'tiket': t,
    });
    if (hasil == true) muatUlang();
  }
  
  Future<void> hapus(Map<String, dynamic> t) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus tiket?"),
        content: Text("Tiket atas nama ${t['nama']} akan dihapus permanen."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
    if (ya != true) return;

    await DB.hapus(t['id']);
    if (!mounted) return;
    muatUlang();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Tiket berhasil dihapus")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: semuaTiket,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator(color: Colors.white));
        }

        final data = snapshot.data ?? [];

        if (data.isEmpty) {
          return const Center(
            child: Text(
              'Belum ada tiket.\nCari penerbangan dulu ya!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: data.length,
          itemBuilder: (context, i) {
            Map<String, dynamic> t = data[data.length - 1 - i];
            Map<String, dynamic> f = t['penerbangan'];
            return KartuPutih(
              padding: 6,
              child: ListTile(
                leading: Hero(
                  tag: 'logo-${t['id']}',
                  child: CircleAvatar(
                    backgroundColor: f['warna'],
                    child: Text(f['kode'], style: const TextStyle(color: Colors.white)),
                  ),
                ),
                title: Text(
                  '${kodeKota(f['asal'])} → ${kodeKota(f['tujuan'])}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${t['nama']}\n${t['tanggal']} · Kursi ${t['kursi']}'),
                isThreeLine: true,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Edit',
                      icon: const Icon(Icons.edit, color: Color(0xFF1B3A7A)),
                      onPressed: () => ubah(t),
                    ),
                    IconButton(
                      tooltip: 'Hapus',
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => hapus(t),
                    ),
                  ],
                ),
                onTap: () => Navigator.pushNamed(context, '/pass', arguments: t),
              ),
            );
          },
        );
      },
    );
  }
}


class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
      
        Center(
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white,
            child: ClipOval(
              child: Image.asset(
                'assets/image/saya.png',
                width: 112,
                height: 112,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person, size: 64, color: Color(0xFF1B3A7A));
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        
        const Center(
          child: Text(
            'Muhammad iqbal patih', 
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),
        const KartuPutih(
          padding: 6,
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.person, color: Color(0xFF1B3A7A)),
                title: Text('Nama'),
                subtitle: Text('Muhammad iqbal patih'), 
              ),
              ListTile(
                leading: Icon(Icons.badge, color: Color(0xFF1B3A7A)),
                title: Text('NIM'),
                subtitle: Text('1062548'), 
              ),
              ListTile(
                leading: Icon(Icons.school, color: Color(0xFF1B3A7A)),
                title: Text('Program Studi'),
                subtitle: Text('TRPL'), 
              ),
            ],
          ),
        ),
      ],
    );
  }
}