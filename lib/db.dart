import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

class DB {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;

    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    }

    final path = kIsWeb
        ? 'skynusa.db'
        : join(await getDatabasesPath(), 'skynusa.db');

    _db = await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE tiket (
            id TEXT PRIMARY KEY,
            nama TEXT,
            nik TEXT,
            hp TEXT,
            tanggal TEXT,
            kelas TEXT,
            jumlah INTEGER,
            kursi TEXT,
            gate TEXT,
            penerbangan TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE tiket ADD COLUMN nik TEXT');
          await db.execute('ALTER TABLE tiket ADD COLUMN hp TEXT');
          await db.execute('ALTER TABLE tiket ADD COLUMN jumlah INTEGER');
        }
      },
    );
    return _db!;
  }

  // CREATE
  static Future<void> simpan(Map<String, dynamic> tiket) async {
    final db = await database;

    Map f = Map.from(tiket['penerbangan']);
    f['warna'] = (f['warna'] as Color).toARGB32();

    await db.insert(
      'tiket',
      {
        'id': tiket['id'],
        'nama': tiket['nama'],
        'nik': tiket['nik'],
        'hp': tiket['hp'],
        'tanggal': tiket['tanggal'],
        'kelas': tiket['kelas'],
        'jumlah': tiket['jumlah'],
        'kursi': tiket['kursi'],
        'gate': tiket['gate'],
        'penerbangan': jsonEncode(f),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ
  static Future<List<Map<String, dynamic>>> ambilSemua() async {
    final db = await database;
    final hasil = await db.query('tiket', orderBy: 'rowid ASC');

    return hasil.map((row) {
      Map<String, dynamic> f = jsonDecode(row['penerbangan'] as String);
      f['warna'] = Color(f['warna'] as int);

      return {
        'id': row['id'],
        'nama': row['nama'],
        'nik': row['nik'] ?? '',
        'hp': row['hp'] ?? '',
        'tanggal': row['tanggal'],
        'kelas': row['kelas'],
        'jumlah': row['jumlah'] ?? 1,
        'kursi': row['kursi'],
        'gate': row['gate'],
        'penerbangan': f,
      };
    }).toList();
  }


  static Future<void> update(Map<String, dynamic> tiket) async {
    final db = await database;
    await db.update(
      'tiket',
      {
        'nama': tiket['nama'],
        'nik': tiket['nik'],
        'hp': tiket['hp'],
        'kelas': tiket['kelas'],
      },
      where: 'id = ?',
      whereArgs: [tiket['id']],
    );
  }

  // DELETE
  static Future<void> hapus(String id) async {
    final db = await database;
    await db.delete('tiket', where: 'id = ?', whereArgs: [id]);
  }
}