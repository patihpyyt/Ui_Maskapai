import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'widgets.dart';
import 'home.dart';
import 'pesan.dart';
import 'profile.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkyNusa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF1B3A7A)),
        textTheme: GoogleFonts.manropeTextTheme(),
      ),
      onGenerateInitialRoutes: (initialRoute) => [
        MaterialPageRoute(builder: (context) => const SplashPage()),
      ],
      routes: {
        '/daftar': (context) => const DaftarPage(),
        '/booking': (context) => const BookingPage(),
        '/pass': (context) => const PassPage(),
      },
    );
  }
}


class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainPage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SkyBackground(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Lottie.asset(
              'assets/lottie/plane.json',
              width: 300,
              height: 300,
              fit: BoxFit.contain,
              repeat: true, 
              errorBuilder: (context, error, stackTrace) {
                return Image.asset("assets/image/no.png", width: 250);
              },
            ),
            const SizedBox(height: 10,),
            Text(
              'SkyNusa',
              style: GoogleFonts.manrope(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            const Text(
              'Terbang antar kota Indonesia',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  void pindah(int i) {
    setState(() {
      index = i;
    });
  }

  Widget menuDrawer(IconData icon, Widget teks, int tujuan) {
    return ListTile(
      leading: Icon(icon, color: Color(0xFF1B3A7A)),
      title: teks,
      onTap: () {
        pindah(tujuan);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> halaman = [
      HomePage(pindah: pindah),
      const CariPage(),
      const TiketPage(),
      const ProfilPage(),
    ];

    return SkyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text("SkyNusa", style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        drawer: Drawer(
          child: ListView(
            children: [
            UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: Color(0xFF1B3A7A)),

                accountName: const Text(
                  'muhammad iqbal patih', 
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),

                accountEmail: const Text(
                  'NIM 1062548', 
                ),

              
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/image/saya.png',
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.person, size: 40, color: Color(0xFF1B3A7A));
                      },
                    ),
                  ),
                ),
              ),
              menuDrawer(Icons.home, const Text("Beranda"), 0),
              menuDrawer(Icons.search, const Text("Cari Tiket"), 1),
              menuDrawer(Icons.confirmation_number, const Text("Tiket Saya"), 2),
              menuDrawer(Icons.person, const Text("Profil"), 3),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.info, color: Color(0xFF1B3A7A)),
                title: const Text('Tentang Aplikasi'),
                onTap: () {
                  Navigator.pop(context);
                  showAboutDialog(
                    context: context,
                    applicationName: 'SkyNusa',
                    applicationVersion: '1.0.0',
                    children: [const Text('Aplikasi pemesanan tiket pesawat antar kota Indonesia.')],
                  );
                },
              ),
            ],
          ),
        ),
        body: halaman[index],
        floatingActionButton: index == 1
            ? null
            : FloatingActionButton.extended(
                onPressed: () => pindah(1),
                backgroundColor: Color.fromARGB(255, 255, 226, 40),
                foregroundColor: Color(0xFF1B3A7A),
                icon: const Icon(Icons.flight_takeoff),
                label: const Text('Cari Tiket'),
              ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          onTap: pindah,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFF1B3A7A),
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
            BottomNavigationBarItem(icon: Icon(Icons.confirmation_number), label: 'Tiket'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}