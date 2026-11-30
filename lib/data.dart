import 'package:flutter/material.dart';

Map<String, String> profil = {
  'nama': 'Muhammad iqbal patih',
  'nim': '1062548',
  'prodi': 'Teknologi Rekayasa Perangkat Lunak',
};

List<String> kota = [
  'Jakarta (CGK)',
  'Surabaya (SUB)',
  'Denpasar (DPS)',
  'Yogyakarta (YIA)',
  'Makassar (UPG)',
  'Medan (KNO)',
  'Bandung (BDO)',
  'Lombok (LOP)',
  'Labuan Bajo (LBJ)',
  'Manado (MDC)',
];
List<Map<String, dynamic>> tiketSaya = [];

String namaKota(String k) {
  
  List<String> bagian = k.split(' (');
  return bagian[0];
}

String kodeKota(String k) {
  List<String> bagian = k.split('(');
  String kode = bagian[1];          
  return kode.replaceAll(')', '');  
}

String rupiah(int harga) {
  String angka = harga.toString(); 
  String hasil = '';
  int hitung = 0; 

  for (int i = angka.length - 1; i >= 0; i--) {
    hasil = angka[i] + hasil; 
    hitung = hitung + 1;

    
    if (hitung == 3 && i != 0) {
      hasil = '.' + hasil;
      hitung = 0;
    }
  }
  return 'Rp ' + hasil;
}

String formatTanggal(DateTime d) {
  return d.day.toString() + '/' + d.month.toString() + '/' + d.year.toString();
}

String duaDigit(int angka) {
  if (angka < 10) {
    return '0' + angka.toString();
  }
  return angka.toString();
}

String formatJam(int menit) {
  int jam = menit ~/ 60;        
  int sisa = menit - jam * 60;  
  if (jam >= 24) {
    jam = jam - 24;           
  }
  return duaDigit(jam) + ':' + duaDigit(sisa);
}

String formatDurasi(int menit) {
  int jam = menit ~/ 60;
  int sisa = menit - jam * 60;
  return jam.toString() + 'j ' + sisa.toString() + 'm';
}

List<Map<String, dynamic>> buatPenerbangan(String asal, String tujuan) {

  int dasar = 600000 + (asal.length + tujuan.length) * 30000;
  List<Map<String, dynamic>> hasil = [];

  hasil.add({
    'maskapai': 'Garuda Indonesia',
    'kode': 'GA',
    'warna': Colors.blue,
    'asal': asal,
    'tujuan': tujuan,
    'jam': 6,        
    'durasi': 90,    
    'harga': dasar,
  });

  hasil.add({
    'maskapai': 'Lion Air',
    'kode': 'JT',
    'warna': Colors.red,
    'asal': asal,
    'tujuan': tujuan,
    'jam': 9,
    'durasi': 120,
    'harga': dasar - 80000,
  });

  hasil.add({
    'maskapai': 'Citilink',
    'kode': 'QG',
    'warna': Colors.green,
    'asal': asal,
    'tujuan': tujuan,
    'jam': 12,
    'durasi': 100,
    'harga': dasar + 60000,
  });
  hasil.add({
    'maskapai': 'Batik Air',
    'kode': 'ID',
    'warna': Colors.brown,
    'asal': asal,
    'tujuan': tujuan,
    'jam': 15,
    'durasi': 85,
    'harga': dasar - 40000,
  });

 
  hasil.add({
    'maskapai': 'Super Air Jet',
    'kode': 'IU',
    'warna': Colors.purple,
    'asal': asal,
    'tujuan': tujuan,
    'jam': 18,
    'durasi': 110,
    'harga': dasar + 120000,
  });

  return hasil; 
}