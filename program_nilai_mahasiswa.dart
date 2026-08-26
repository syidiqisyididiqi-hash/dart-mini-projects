import 'dart:io';

// Menyimpan seluruh data mahasiswa
List<Map<String, dynamic>> mahasiswaList = [];

void main() {
  bool running = true;

  while (running) {
    tampilkanMenu();

    stdout.write('Pilih menu [1-9]: ');
    String? pilihan = stdin.readLineSync();

    print('');

    switch (pilihan) {
      case '1':
        tambahMahasiswa();
        break;

      case '2':
        tampilkanSemuaMahasiswa();
        break;

      case '3':
        cariMahasiswa();
        break;

      case '4':
        detailMahasiswa();
        break;

      case '5':
        editMahasiswa();
        break;

      case '6':
        hapusMahasiswa();
        break;

      case '7':
        tampilkanStatistik();
        break;

      case '8':
        tampilkanRanking();
        break;

      case '9':
        running = false;
        print('========================================');
        print('  Program selesai. Terima kasih!');
        print('========================================');
        break;

      default:
        print('Pilihan menu tidak valid.');
    }

    if (running) {
      print('');
      stdout.write('Tekan ENTER untuk kembali ke menu...');
      stdin.readLineSync();
      print('');
    }
  }
}

// ============================================================
// MENU UTAMA
// ============================================================

void tampilkanMenu() {
  print('========================================');
  print('       SISTEM NILAI MAHASISWA');
  print('========================================');
  print('1. Tambah Data Mahasiswa');
  print('2. Tampilkan Semua Mahasiswa');
  print('3. Cari Mahasiswa');
  print('4. Lihat Detail Mahasiswa');
  print('5. Edit Nilai Mahasiswa');
  print('6. Hapus Data Mahasiswa');
  print('7. Statistik Nilai');
  print('8. Ranking Mahasiswa');
  print('9. Keluar');
  print('========================================');
}

// ============================================================
// TAMBAH MAHASISWA
// ============================================================

void tambahMahasiswa() {
  print('========================================');
  print('        TAMBAH DATA MAHASISWA');
  print('========================================');

  stdout.write('Masukkan NIM   : ');
  String? nim = stdin.readLineSync();

  if (nim == null || nim.trim().isEmpty) {
    print('NIM tidak boleh kosong.');
    return;
  }

  nim = nim.trim();

  // Mengecek apakah NIM sudah terdaftar
  bool nimSudahAda = mahasiswaList.any((mahasiswa) => mahasiswa['nim'] == nim);

  if (nimSudahAda) {
    print('NIM $nim sudah terdaftar.');
    print('Silakan gunakan NIM lain.');
    return;
  }

  stdout.write('Masukkan Nama  : ');
  String? nama = stdin.readLineSync();

  if (nama == null || nama.trim().isEmpty) {
    print('Nama tidak boleh kosong.');
    return;
  }

  nama = nama.trim();

  double tugas = inputNilai('Nilai Tugas');
  double uts = inputNilai('Nilai UTS');
  double uas = inputNilai('Nilai UAS');

  double nilaiAkhir = hitungNilaiAkhir(tugas: tugas, uts: uts, uas: uas);

  String grade = tentukanGrade(nilaiAkhir);
  String status = tentukanStatus(nilaiAkhir);

  mahasiswaList.add({
    'nim': nim,
    'nama': nama,
    'tugas': tugas,
    'uts': uts,
    'uas': uas,
    'akhir': nilaiAkhir,
    'grade': grade,
    'status': status,
  });

  print('');
  print('========================================');
  print('       DATA BERHASIL DITAMBAHKAN');
  print('========================================');
  print('NIM         : $nim');
  print('Nama        : $nama');
  print('Nilai Akhir : ${formatNilai(nilaiAkhir)}');
  print('Grade       : $grade');
  print('Status      : $status');
  print('========================================');
}

// ============================================================
// INPUT NILAI
// ============================================================

double inputNilai(String namaNilai) {
  while (true) {
    stdout.write('$namaNilai : ');
    String? input = stdin.readLineSync();

    double? nilai = double.tryParse(input ?? '');

    if (nilai == null) {
      print('Input harus berupa angka.');
      continue;
    }

    if (nilai < 0 || nilai > 100) {
      print('Nilai harus berada di antara 0 - 100.');
      continue;
    }

    return nilai;
  }
}

// ============================================================
// HITUNG NILAI AKHIR
// ============================================================

double hitungNilaiAkhir({
  required double tugas,
  required double uts,
  required double uas,
}) {
  double hasil = (tugas * 0.30) + (uts * 0.30) + (uas * 0.40);

  return hasil;
}

// ============================================================
// TENTUKAN GRADE
// ============================================================

String tentukanGrade(double nilaiAkhir) {
  if (nilaiAkhir >= 90) {
    return 'A';
  } else if (nilaiAkhir >= 80) {
    return 'B';
  } else if (nilaiAkhir >= 70) {
    return 'C';
  } else if (nilaiAkhir >= 60) {
    return 'D';
  } else {
    return 'E';
  }
}

// ============================================================
// TENTUKAN STATUS
// ============================================================

String tentukanStatus(double nilaiAkhir) {
  if (nilaiAkhir >= 70) {
    return 'LULUS';
  } else {
    return 'TIDAK LULUS';
  }
}

// ============================================================
// TAMPILKAN SEMUA MAHASISWA
// ============================================================

void tampilkanSemuaMahasiswa() {
  print('========================================');
  print('          DATA SEMUA MAHASISWA');
  print('========================================');

  if (mahasiswaList.isEmpty) {
    print('Belum ada data mahasiswa.');
    return;
  }

  print('No  NIM       Nama          Tugas   UTS   UAS   Akhir  Grade  Status');

  print(
    '---------------------------------------------------------------------',
  );

  for (int i = 0; i < mahasiswaList.length; i++) {
    Map<String, dynamic> mahasiswa = mahasiswaList[i];

    print(
      '${(i + 1).toString().padRight(4)}'
      '${mahasiswa['nim'].toString().padRight(10)}'
      '${mahasiswa['nama'].toString().padRight(14)}'
      '${formatNilai(mahasiswa['tugas']).padRight(8)}'
      '${formatNilai(mahasiswa['uts']).padRight(6)}'
      '${formatNilai(mahasiswa['uas']).padRight(6)}'
      '${formatNilai(mahasiswa['akhir']).padRight(8)}'
      '${mahasiswa['grade'].toString().padRight(7)}'
      '${mahasiswa['status']}',
    );
  }

  print(
    '---------------------------------------------------------------------',
  );
  print('Total Mahasiswa : ${mahasiswaList.length}');
}

// ============================================================
// CARI MAHASISWA
// ============================================================

void cariMahasiswa() {
  print('========================================');
  print('           CARI MAHASISWA');
  print('========================================');

  if (mahasiswaList.isEmpty) {
    print('Belum ada data mahasiswa.');
    return;
  }

  stdout.write('Masukkan NIM yang dicari : ');
  String? nim = stdin.readLineSync();

  if (nim == null || nim.trim().isEmpty) {
    print('NIM tidak boleh kosong.');
    return;
  }

  Map<String, dynamic>? mahasiswa = cariBerdasarkanNim(nim.trim());

  if (mahasiswa == null) {
    print('');
    print('Data mahasiswa dengan NIM $nim tidak ditemukan.');
    return;
  }

  print('');
  print('Data mahasiswa ditemukan.');
  print('----------------------------------------');
  print('NIM         : ${mahasiswa['nim']}');
  print('Nama        : ${mahasiswa['nama']}');
  print('Nilai Tugas : ${formatNilai(mahasiswa['tugas'])}');
  print('Nilai UTS   : ${formatNilai(mahasiswa['uts'])}');
  print('Nilai UAS   : ${formatNilai(mahasiswa['uas'])}');
  print('Nilai Akhir : ${formatNilai(mahasiswa['akhir'])}');
  print('Grade       : ${mahasiswa['grade']}');
  print('Status      : ${mahasiswa['status']}');
  print('----------------------------------------');
}

// ============================================================
// CARI BERDASARKAN NIM
// ============================================================

Map<String, dynamic>? cariBerdasarkanNim(String nim) {
  for (Map<String, dynamic> mahasiswa in mahasiswaList) {
    if (mahasiswa['nim'] == nim) {
      return mahasiswa;
    }
  }

  return null;
}

// ============================================================
// DETAIL MAHASISWA
// ============================================================

void detailMahasiswa() {
  print('========================================');
  print('          DETAIL MAHASISWA');
  print('========================================');

  if (mahasiswaList.isEmpty) {
    print('Belum ada data mahasiswa.');
    return;
  }

  stdout.write('Masukkan NIM : ');
  String? nim = stdin.readLineSync();

  if (nim == null || nim.trim().isEmpty) {
    print('NIM tidak boleh kosong.');
    return;
  }

  Map<String, dynamic>? mahasiswa = cariBerdasarkanNim(nim.trim());

  if (mahasiswa == null) {
    print('Mahasiswa dengan NIM $nim tidak ditemukan.');
    return;
  }

  double tugas = mahasiswa['tugas'];
  double uts = mahasiswa['uts'];
  double uas = mahasiswa['uas'];

  double kontribusiTugas = tugas * 0.30;
  double kontribusiUts = uts * 0.30;
  double kontribusiUas = uas * 0.40;

  print('');
  print('========================================');
  print('          DETAIL NILAI MAHASISWA');
  print('========================================');

  print('NIM  : ${mahasiswa['nim']}');
  print('Nama : ${mahasiswa['nama']}');

  print('');
  print('Nilai Tugas');
  print('  Nilai      : ${formatNilai(tugas)}');
  print('  Bobot      : 30%');
  print('  Kontribusi : ${formatNilai(kontribusiTugas)}');

  print('');
  print('Nilai UTS');
  print('  Nilai      : ${formatNilai(uts)}');
  print('  Bobot      : 30%');
  print('  Kontribusi : ${formatNilai(kontribusiUts)}');

  print('');
  print('Nilai UAS');
  print('  Nilai      : ${formatNilai(uas)}');
  print('  Bobot      : 40%');
  print('  Kontribusi : ${formatNilai(kontribusiUas)}');

  print('');
  print('----------------------------------------');
  print('Nilai Akhir : ${formatNilai(mahasiswa['akhir'])}');
  print('Grade       : ${mahasiswa['grade']}');
  print('Status      : ${mahasiswa['status']}');
  print('========================================');
}

// ============================================================
// EDIT MAHASISWA
// ============================================================

void editMahasiswa() {
  print('========================================');
  print('          EDIT NILAI MAHASISWA');
  print('========================================');

  if (mahasiswaList.isEmpty) {
    print('Belum ada data mahasiswa.');
    return;
  }

  stdout.write('Masukkan NIM : ');
  String? nim = stdin.readLineSync();

  if (nim == null || nim.trim().isEmpty) {
    print('NIM tidak boleh kosong.');
    return;
  }

  Map<String, dynamic>? mahasiswa = cariBerdasarkanNim(nim.trim());

  if (mahasiswa == null) {
    print('Mahasiswa dengan NIM $nim tidak ditemukan.');
    return;
  }

  print('');
  print('Data ditemukan.');
  print('Nama         : ${mahasiswa['nama']}');
  print('Nilai Tugas  : ${formatNilai(mahasiswa['tugas'])}');
  print('Nilai UTS    : ${formatNilai(mahasiswa['uts'])}');
  print('Nilai UAS    : ${formatNilai(mahasiswa['uas'])}');

  print('');
  print('Masukkan nilai baru.');

  double tugas = inputNilai('Nilai Tugas Baru');
  double uts = inputNilai('Nilai UTS Baru');
  double uas = inputNilai('Nilai UAS Baru');

  double nilaiAkhir = hitungNilaiAkhir(tugas: tugas, uts: uts, uas: uas);

  String grade = tentukanGrade(nilaiAkhir);
  String status = tentukanStatus(nilaiAkhir);

  mahasiswa['tugas'] = tugas;
  mahasiswa['uts'] = uts;
  mahasiswa['uas'] = uas;
  mahasiswa['akhir'] = nilaiAkhir;
  mahasiswa['grade'] = grade;
  mahasiswa['status'] = status;

  print('');
  print('========================================');
  print('        DATA BERHASIL DIUPDATE');
  print('========================================');
  print('Nilai Akhir : ${formatNilai(nilaiAkhir)}');
  print('Grade       : $grade');
  print('Status      : $status');
  print('========================================');
}

// ============================================================
// HAPUS MAHASISWA
// ============================================================

void hapusMahasiswa() {
  print('========================================');
  print('          HAPUS DATA MAHASISWA');
  print('========================================');

  if (mahasiswaList.isEmpty) {
    print('Belum ada data mahasiswa.');
    return;
  }

  stdout.write('Masukkan NIM yang ingin dihapus : ');
  String? nim = stdin.readLineSync();

  if (nim == null || nim.trim().isEmpty) {
    print('NIM tidak boleh kosong.');
    return;
  }

  Map<String, dynamic>? mahasiswa = cariBerdasarkanNim(nim.trim());

  if (mahasiswa == null) {
    print('Mahasiswa dengan NIM $nim tidak ditemukan.');
    return;
  }

  print('');
  print('Data mahasiswa:');
  print('NIM  : ${mahasiswa['nim']}');
  print('Nama : ${mahasiswa['nama']}');

  print('');
  stdout.write('Apakah Anda yakin ingin menghapus? [Y/N]: ');
  String? konfirmasi = stdin.readLineSync();

  if (konfirmasi?.toUpperCase() == 'Y') {
    mahasiswaList.remove(mahasiswa);

    print('');
    print('Data mahasiswa berhasil dihapus.');
  } else {
    print('');
    print('Penghapusan dibatalkan.');
  }
}

// ============================================================
// STATISTIK NILAI
// ============================================================

void tampilkanStatistik() {
  print('========================================');
  print('           STATISTIK NILAI');
  print('========================================');

  if (mahasiswaList.isEmpty) {
    print('Belum ada data mahasiswa.');
    return;
  }

  double totalNilai = 0;
  double nilaiTertinggi = mahasiswaList.first['akhir'];
  double nilaiTerendah = mahasiswaList.first['akhir'];

  int jumlahLulus = 0;
  int jumlahTidakLulus = 0;

  int jumlahA = 0;
  int jumlahB = 0;
  int jumlahC = 0;
  int jumlahD = 0;
  int jumlahE = 0;

  for (Map<String, dynamic> mahasiswa in mahasiswaList) {
    double nilai = mahasiswa['akhir'];

    totalNilai += nilai;

    if (nilai > nilaiTertinggi) {
      nilaiTertinggi = nilai;
    }

    if (nilai < nilaiTerendah) {
      nilaiTerendah = nilai;
    }

    if (mahasiswa['status'] == 'LULUS') {
      jumlahLulus++;
    } else {
      jumlahTidakLulus++;
    }

    switch (mahasiswa['grade']) {
      case 'A':
        jumlahA++;
        break;

      case 'B':
        jumlahB++;
        break;

      case 'C':
        jumlahC++;
        break;

      case 'D':
        jumlahD++;
        break;

      case 'E':
        jumlahE++;
        break;
    }
  }

  double rataRata = totalNilai / mahasiswaList.length;

  print('');
  print('Total Mahasiswa       : ${mahasiswaList.length}');
  print('Mahasiswa Lulus       : $jumlahLulus');
  print('Mahasiswa Tidak Lulus : $jumlahTidakLulus');

  print('');
  print('Nilai Tertinggi       : ${formatNilai(nilaiTertinggi)}');
  print('Nilai Terendah        : ${formatNilai(nilaiTerendah)}');
  print('Nilai Rata-rata       : ${formatNilai(rataRata)}');

  print('');
  print('Jumlah Grade A        : $jumlahA');
  print('Jumlah Grade B        : $jumlahB');
  print('Jumlah Grade C        : $jumlahC');
  print('Jumlah Grade D        : $jumlahD');
  print('Jumlah Grade E        : $jumlahE');

  print('========================================');
}

// ============================================================
// RANKING MAHASISWA
// ============================================================

void tampilkanRanking() {
  print('========================================');
  print('          RANKING MAHASISWA');
  print('========================================');

  if (mahasiswaList.isEmpty) {
    print('Belum ada data mahasiswa.');
    return;
  }

  // Membuat salinan agar urutan data asli tidak berubah
  List<Map<String, dynamic>> ranking = List.from(mahasiswaList);

  ranking.sort(
    (a, b) => (b['akhir'] as double).compareTo(a['akhir'] as double),
  );

  print('');
  print('Rank  NIM       Nama          Nilai    Grade  Status');
  print('-----------------------------------------------------');

  for (int i = 0; i < ranking.length; i++) {
    Map<String, dynamic> mahasiswa = ranking[i];

    print(
      '${(i + 1).toString().padRight(6)}'
      '${mahasiswa['nim'].toString().padRight(10)}'
      '${mahasiswa['nama'].toString().padRight(14)}'
      '${formatNilai(mahasiswa['akhir']).padRight(9)}'
      '${mahasiswa['grade'].toString().padRight(7)}'
      '${mahasiswa['status']}',
    );
  }

  print('-----------------------------------------------------');
}

// ============================================================
// FORMAT NILAI
// ============================================================

String formatNilai(double nilai) {
  return nilai.toStringAsFixed(2);
}
