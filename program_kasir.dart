import 'dart:io';

void main() {
  bool programBerjalan = true;

  while (programBerjalan) {
    tampilkanHeader();

    List<Map<String, dynamic>> keranjang = [];

    // INPUT BARANG

    while (true) {
      print('\n--- TAMBAH BARANG ---');

      stdout.write('Kode barang     : ');
      String kode = stdin.readLineSync()!.trim();

      stdout.write('Nama barang     : ');
      String nama = stdin.readLineSync()!.trim();

      stdout.write('Kategori        : ');
      String kategori = stdin.readLineSync()!.trim();

      double harga = inputAngka('Harga barang    : Rp');

      int jumlah = inputInteger('Jumlah barang   : ');

      double subtotal = harga * jumlah;

      keranjang.add({
        'kode': kode,
        'nama': nama,
        'kategori': kategori,
        'harga': harga,
        'jumlah': jumlah,
        'subtotal': subtotal,
      });

      print('\nBarang berhasil ditambahkan.');
      print('Subtotal: Rp${formatRupiah(subtotal)}');

      stdout.write('\nTambah barang lagi? (y/n): ');
      String pilihan = stdin.readLineSync()!.toLowerCase().trim();

      if (pilihan != 'y') {
        break;
      }
    }

    // HITUNG TOTAL

    double totalBelanja = hitungTotal(keranjang);

    int totalItem = hitungJumlahItem(keranjang);

    // HITUNG DISKON

    double diskon = hitungDiskon(totalBelanja);

    double totalBayar = totalBelanja - diskon;

    // TAMPILKAN RINGKASAN
 
    print('\n==============================================');
    print('              RINGKASAN BELANJA');
    print('==============================================');

    tampilkanKeranjang(keranjang);

    print('----------------------------------------------');
    print('Total Item       : $totalItem');
    print('Total Belanja    : Rp${formatRupiah(totalBelanja)}');
    print('Diskon           : Rp${formatRupiah(diskon)}');
    print('Total Pembayaran : Rp${formatRupiah(totalBayar)}');

    // PEMBAYARAN

    double uangBayar;

    while (true) {
      print('\n--- PEMBAYARAN ---');

      uangBayar = inputAngka('Uang pembayaran : Rp');

      if (uangBayar < totalBayar) {
        double kekurangan = totalBayar - uangBayar;

        print('\nUang tidak cukup!');
        print('Kekurangan: Rp${formatRupiah(kekurangan)}');
      } else {
        break;
      }
    }

    double kembalian = uangBayar - totalBayar;

    // CETAK STRUK

    print('\n\n');
    cetakStruk(
      keranjang,
      totalItem,
      totalBelanja,
      diskon,
      totalBayar,
      uangBayar,
      kembalian,
    );

    // TRANSAKSI BARU

    print('\n');
    stdout.write('Transaksi baru? (y/n): ');

    String transaksiBaru = stdin.readLineSync()!.toLowerCase().trim();

    if (transaksiBaru != 'y') {
      programBerjalan = false;
    }
  }

  print('\nProgram kasir selesai.');
}

// HEADER

void tampilkanHeader() {
  print('\n');
  print('==============================================');
  print('              PROGRAM KASIR');
  print('==============================================');
}

// INPUT ANGKA

double inputAngka(String pesan) {
  while (true) {
    stdout.write(pesan);

    String input = stdin.readLineSync()!.trim();

    String angkaBersih = input.replaceAll('.', '').replaceAll(',', '');

    double? nilai = double.tryParse(angkaBersih);

    if (nilai != null && nilai > 0) {
      return nilai;
    }

    print('Input tidak valid. Masukkan angka yang benar.');
  }
}

// INPUT INTEGER

int inputInteger(String pesan) {
  while (true) {
    stdout.write(pesan);

    String input = stdin.readLineSync()!.trim();

    int? nilai = int.tryParse(input);

    if (nilai != null && nilai > 0) {
      return nilai;
    }

    print('Jumlah harus berupa angka lebih dari 0.');
  }
}

// HITUNG TOTAL

double hitungTotal(List<Map<String, dynamic>> keranjang) {
  double total = 0;

  for (var barang in keranjang) {
    total += barang['subtotal'];
  }

  return total;
}

// HITUNG JUMLAH ITEM

int hitungJumlahItem(List<Map<String, dynamic>> keranjang) {
  int totalItem = 0;

  for (var barang in keranjang) {
    totalItem += barang['jumlah'] as int;
  }

  return totalItem;
}

// HITUNG DISKON

double hitungDiskon(double total) {
  if (total >= 500000) {
    return total * 0.10;
  } else if (total >= 300000) {
    return total * 0.05;
  } else {
    return 0;
  }
}

// TAMPILKAN KERANJANG

void tampilkanKeranjang(List<Map<String, dynamic>> keranjang) {
  for (int i = 0; i < keranjang.length; i++) {
    var barang = keranjang[i];

    print('${i + 1}. ${barang['nama']}');

    print('   Kode      : ${barang['kode']}');

    print('   Kategori  : ${barang['kategori']}');

    print('   Harga     : Rp${formatRupiah(barang['harga'])}');

    print('   Jumlah    : ${barang['jumlah']}');

    print('   Subtotal  : Rp${formatRupiah(barang['subtotal'])}');

    print('');
  }
}

// CETAK STRUK

void cetakStruk(
  List<Map<String, dynamic>> keranjang,
  int totalItem,
  double totalBelanja,
  double diskon,
  double totalBayar,
  double uangBayar,
  double kembalian,
) {
  print('==============================================');
  print('                 STRUK BELANJA');
  print('==============================================');
  print('Tanggal : ${DateTime.now()}');
  print('----------------------------------------------');

  for (int i = 0; i < keranjang.length; i++) {
    var barang = keranjang[i];

    print('${i + 1}. ${barang['nama']}');

    print(
      '   ${barang['jumlah']} x '
      'Rp${formatRupiah(barang['harga'])}',
    );

    print(
      '   Subtotal : '
      'Rp${formatRupiah(barang['subtotal'])}',
    );
  }

  print('----------------------------------------------');

  print('Total Item       : $totalItem');

  print(
    'Total Belanja    : '
    'Rp${formatRupiah(totalBelanja)}',
  );

  print(
    'Diskon           : '
    'Rp${formatRupiah(diskon)}',
  );

  print(
    'Total Pembayaran : '
    'Rp${formatRupiah(totalBayar)}',
  );

  print(
    'Uang Bayar       : '
    'Rp${formatRupiah(uangBayar)}',
  );

  print(
    'Kembalian        : '
    'Rp${formatRupiah(kembalian)}',
  );

  print('==============================================');
  print('             TERIMA KASIH');
  print('==============================================');
}

// FORMAT RUPIAH

String formatRupiah(double angka) {
  int nilai = angka.round();

  String angkaString = nilai.toString();

  String hasil = '';

  int hitung = 0;

  for (int i = angkaString.length - 1; i >= 0; i--) {
    hasil = angkaString[i] + hasil;
    hitung++;

    if (hitung == 3 && i != 0) {
      hasil = '.$hasil';
      hitung = 0;
    }
  }

  return hasil;
}
