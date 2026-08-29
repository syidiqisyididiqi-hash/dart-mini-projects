
import 'dart:io';

class Book {
  int id;
  String title;
  String author;
  int year;
  bool isBorrowed;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.year,
    this.isBorrowed = false,
  });

  String get status {
    return isBorrowed ? 'Dipinjam' : 'Tersedia';
  }
}

List<Book> books = [];
int nextId = 1;

void main() {
  while (true) {
    showMenu();

    stdout.write('Pilih menu: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addBook();
        break;
      case '2':
        showBooks();
        break;
      case '3':
        searchBook();
        break;
      case '4':
        editBook();
        break;
      case '5':
        deleteBook();
        break;
      case '6':
        borrowBook();
        break;
      case '7':
        returnBook();
        break;
      case '8':
        showAvailableBooks();
        break;
      case '9':
        showBorrowedBooks();
        break;
      case '0':
        print('\nProgram selesai.');
        return;
      default:
        print('\nPilihan menu tidak valid.');
    }

    stdout.write('\nTekan Enter untuk kembali ke menu...');
    stdin.readLineSync();
    print('');
  }
}

void showMenu() {
  print('========================================');
  print('           MANAJEMEN BUKU');
  print('========================================');
  print('1. Tambah Buku');
  print('2. Tampilkan Semua Buku');
  print('3. Cari Buku');
  print('4. Edit Buku');
  print('5. Hapus Buku');
  print('6. Pinjam Buku');
  print('7. Kembalikan Buku');
  print('8. Tampilkan Buku Tersedia');
  print('9. Tampilkan Buku Dipinjam');
  print('0. Keluar');
  print('========================================');
}

void addBook() {
  print('\n=== TAMBAH BUKU ===');

  String title = readRequired('Judul        : ');
  String author = readRequired('Penulis      : ');
  int year = readYear();

  Book book = Book(
    id: nextId,
    title: title,
    author: author,
    year: year,
  );

  books.add(book);
  nextId++;

  print('\nBuku berhasil ditambahkan.');
  print('ID Buku: ${book.id}');
}

void showBooks() {
  print('\n=== DAFTAR SEMUA BUKU ===');

  if (books.isEmpty) {
    print('Belum ada data buku.');
    return;
  }

  for (Book book in books) {
    printBook(book);
  }
}

void searchBook() {
  print('\n=== CARI BUKU ===');

  if (books.isEmpty) {
    print('Belum ada data buku.');
    return;
  }

  stdout.write('Masukkan judul atau penulis: ');
  String? keyword = stdin.readLineSync();

  if (keyword == null || keyword.trim().isEmpty) {
    print('Kata pencarian tidak boleh kosong.');
    return;
  }

  String search = keyword.toLowerCase().trim();

  List<Book> results = books.where((book) {
    return book.title.toLowerCase().contains(search) ||
        book.author.toLowerCase().contains(search);
  }).toList();

  if (results.isEmpty) {
    print('Buku tidak ditemukan.');
    return;
  }

  print('\n${results.length} buku ditemukan.');

  for (Book book in results) {
    printBook(book);
  }
}

void editBook() {
  print('\n=== EDIT BUKU ===');

  if (books.isEmpty) {
    print('Belum ada data buku.');
    return;
  }

  int id = readId();
  Book? book = findBookById(id);

  if (book == null) {
    print('Buku dengan ID $id tidak ditemukan.');
    return;
  }

  print('\nData buku saat ini:');
  printBook(book);

  print('\nMasukkan data baru.');

  String title = readRequired('Judul baru        : ');
  String author = readRequired('Penulis baru      : ');
  int year = readYear();

  book.title = title;
  book.author = author;
  book.year = year;

  print('\nData buku berhasil diperbarui.');
}

void deleteBook() {
  print('\n=== HAPUS BUKU ===');

  if (books.isEmpty) {
    print('Belum ada data buku.');
    return;
  }

  int id = readId();
  Book? book = findBookById(id);

  if (book == null) {
    print('Buku dengan ID $id tidak ditemukan.');
    return;
  }

  print('\nBuku yang akan dihapus:');
  printBook(book);

  stdout.write('\nYakin ingin menghapus buku ini? (y/n): ');
  String? confirmation = stdin.readLineSync();

  if (confirmation?.toLowerCase() != 'y') {
    print('Penghapusan dibatalkan.');
    return;
  }

  books.remove(book);

  print('Buku berhasil dihapus.');
}

void borrowBook() {
  print('\n=== PINJAM BUKU ===');

  if (books.isEmpty) {
    print('Belum ada data buku.');
    return;
  }

  int id = readId();
  Book? book = findBookById(id);

  if (book == null) {
    print('Buku dengan ID $id tidak ditemukan.');
    return;
  }

  if (book.isBorrowed) {
    print('Buku sedang dipinjam.');
    return;
  }

  book.isBorrowed = true;

  print('\nBuku berhasil dipinjam.');
  print('Judul  : ${book.title}');
  print('Penulis: ${book.author}');
}

void returnBook() {
  print('\n=== KEMBALIKAN BUKU ===');

  if (books.isEmpty) {
    print('Belum ada data buku.');
    return;
  }

  int id = readId();
  Book? book = findBookById(id);

  if (book == null) {
    print('Buku dengan ID $id tidak ditemukan.');
    return;
  }

  if (!book.isBorrowed) {
    print('Buku sedang tersedia.');
    return;
  }

  book.isBorrowed = false;

  print('\nBuku berhasil dikembalikan.');
  print('Judul  : ${book.title}');
  print('Penulis: ${book.author}');
}

void showAvailableBooks() {
  print('\n=== BUKU TERSEDIA ===');

  List<Book> availableBooks =
      books.where((book) => !book.isBorrowed).toList();

  if (availableBooks.isEmpty) {
    print('Tidak ada buku yang tersedia.');
    return;
  }

  for (Book book in availableBooks) {
    printBook(book);
  }
}

void showBorrowedBooks() {
  print('\n=== BUKU DIPINJAM ===');

  List<Book> borrowedBooks =
      books.where((book) => book.isBorrowed).toList();

  if (borrowedBooks.isEmpty) {
    print('Tidak ada buku yang sedang dipinjam.');
    return;
  }

  for (Book book in borrowedBooks) {
    printBook(book);
  }
}

Book? findBookById(int id) {
  for (Book book in books) {
    if (book.id == id) {
      return book;
    }
  }

  return null;
}

String readRequired(String label) {
  while (true) {
    stdout.write(label);
    String? input = stdin.readLineSync();

    if (input != null && input.trim().isNotEmpty) {
      return input.trim();
    }

    print('Input tidak boleh kosong.');
  }
}

int readYear() {
  while (true) {
    stdout.write('Tahun Terbit   : ');
    String? input = stdin.readLineSync();

    int? year = int.tryParse(input ?? '');

    if (year != null && year > 0 && year <= DateTime.now().year) {
      return year;
    }

    print('Tahun tidak valid.');
  }
}

int readId() {
  while (true) {
    stdout.write('Masukkan ID buku: ');
    String? input = stdin.readLineSync();

    int? id = int.tryParse(input ?? '');

    if (id != null && id > 0) {
      return id;
    }

    print('ID harus berupa angka positif.');
  }
}

void printBook(Book book) {
  print('----------------------------------------');
  print('ID      : ${book.id}');
  print('Judul   : ${book.title}');
  print('Penulis : ${book.author}');
  print('Tahun   : ${book.year}');
  print('Status  : ${book.status}');
  print('----------------------------------------');
}
