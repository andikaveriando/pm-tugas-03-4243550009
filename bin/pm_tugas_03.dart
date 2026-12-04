import 'dart:io';

// Type alias untuk menyimpan data Mata Kuliah menggunakan Record
typedef MataKuliah = ({String nama, int sks, String nilai});

void main() {
  final daftarMk = <MataKuliah>[];

  print('=== KALKULATOR IP SEMESTER ===');
  print('Masukkan data mata kuliah. Kosongkan nama untuk selesai.\n');

  while (true) {
    stdout.write('Nama MK : ');
    final nama = (stdin.readLineSync() ?? '').trim();

    // Berhenti jika pengguna mengosongkan nama
    if (nama.isEmpty) break;

    try {
      stdout.write('SKS     : ');
      final sksTeks = (stdin.readLineSync() ?? '').trim();
      final sks = validasiSks(sksTeks);

      stdout.write('Nilai   : ');
      final nilaiInput = (stdin.readLineSync() ?? '').trim().toUpperCase();
      final nilai = validasiNilai(nilaiInput);

      daftarMk.add((nama: nama, sks: sks, nilai: nilai));
      print('');
    } on FormatException catch (e) {
      print('Data diabaikan: ${e.message}\n');
    }
  }

  // Menampilkan KHS jika ada data
  if (daftarMk.isNotEmpty) {
    cetakKhs(daftarMk, urutkan: true);
  } else {
    print('\nTidak ada data mata kuliah yang dimasukkan.');
  }
}

// 1. Validasi SKS (Melempar FormatException jika tidak valid)
int validasiSks(String input) {
  final angka = int.tryParse(input);
  if (angka == null || angka < 1 || angka > 6) {
    throw FormatException('SKS harus berupa angka 1-6, bukan "$input".');
  }
  return angka;
}

// 2. Validasi Nilai Huruf (Melempar FormatException jika tidak valid)
String validasiNilai(String input) {
  final valid = ['A', 'B', 'C', 'D', 'E'];
  if (!valid.contains(input)) {
    throw FormatException(
      'Nilai huruf harus berupa A, B, C, D, atau E, bukan "$input".',
    );
  }
  return input;
}

// 3. Konversi Nilai Huruf ke Bobot menggunakan Switch Expression (Dart 3)
double bobot(String nilai) {
  return switch (nilai) {
    'A' => 4.0,
    'B' => 3.0,
    'C' => 2.0,
    'D' => 1.0,
    'E' => 0.0,
    _ => 0.0,
  };
}

// 4. Menghitung IP menggunakan Higher-Order Function (fold)
double hitungIp(List<MataKuliah> data) {
  final totalSks = data.fold<int>(0, (acc, mk) => acc + mk.sks);
  if (totalSks == 0) return 0.0;

  final totalBobot = data.fold<double>(
    0.0,
    (acc, mk) => acc + (mk.sks * bobot(mk.nilai)),
  );

  return totalBobot / totalSks;
}

// 5. Menentukan Predikat Kelulusan
String predikat(double ip) {
  if (ip >= 3.51) return 'Dengan Pujian (Cum Laude)';
  if (ip >= 3.00) return 'Memuaskan';
  if (ip >= 2.76) return 'Sangat Memuaskan';
  if (ip >= 2.00) return 'Cukup';
  return 'Kurang';
}

// 6. Mencetak KHS dengan Parameter Bernama & Higher-Order Function (sort & where)
void cetakKhs(List<MataKuliah> data, {bool urutkan = false}) {
  final listTampil = List<MataKuliah>.from(data);

  // Mengurutkan data menggunakan fungsi pembanding (Higher-Order Function)
  if (urutkan) {
    listTampil.sort((a, b) => bobot(b.nilai).compareTo(bobot(a.nilai)));
  }

  print('\n----------------------------------------');
  print('Mata Kuliah               SKS  Nilai');
  print('----------------------------------------');
  for (final mk in listTampil) {
    print(
      '${mk.nama.padRight(25)} ${mk.sks.toString().padRight(4)} ${mk.nilai}',
    );
  }
  print('----------------------------------------');

  final totalSks = listTampil.fold<int>(0, (acc, mk) => acc + mk.sks);
  final ip = hitungIp(listTampil);

  print('Total SKS : $totalSks');
  print('IP        : ${ip.toStringAsFixed(2)} (${predikat(ip)})');

  // Menggunakan higher-order function where untuk mencari bobot < 2.0 (D dan E)
  final perluDiperbaiki = listTampil.where((mk) => bobot(mk.nilai) < 2.0);
  if (perluDiperbaiki.isNotEmpty) {
    final namaMk = perluDiperbaiki.map((mk) => mk.nama).join(', ');
    print('Perlu diperbaiki: $namaMk');
  }
}
