import 'package:flutter/material.dart';


class SkyBackground extends StatelessWidget {
  final Widget child;
  const SkyBackground({super.key, required this.child});

  Widget awan(double lebar, double tinggi) {
    return Container(
      width: lebar,
      height: tinggi,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 255, 255, 0.18),
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF9CCDF2), Color(0xFF4F86CC), Color(0xFF1B3A7A)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(top: 110, left: -50, child: awan(220, 60)),
          Positioned(top: 230, right: -70, child: awan(260, 70)),
          Positioned(top: 420, left: 30, child: awan(150, 40)),
          child,
        ],
      ),
    );
  }
}


class KartuPutih extends StatelessWidget {
  final Widget child;
  final double padding;
  final VoidCallback? onTap;
  const KartuPutih({super.key, required this.child, this.padding = 16, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: EdgeInsets.all(padding), child: child),
      ),
    );
  }
}


class TombolKuning extends StatelessWidget {
  final Widget label;
  final IconData icon;
  final VoidCallback onPressed;
  const TombolKuning({super.key, required this.label, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: label,
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFFFC928),
          foregroundColor: Color(0xFF1B3A7A),
          shape: const StadiumBorder(),
        ),
      ),
    );
  }
}


InputDecoration hiasan(Widget label, IconData icon) {
  return InputDecoration(
    label: label,
    prefixIcon: Icon(icon),
    filled: true,
    fillColor: const Color(0xFFF1F5FA),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
  );
}
