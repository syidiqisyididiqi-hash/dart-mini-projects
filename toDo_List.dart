import 'dart:io';

class Task {
  int id;
  String title;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });
}

List<Task> tasks = [];
int nextId = 1;

void addTask() {
  print('\n========== TAMBAH TUGAS ==========');

  stdout.write('Masukkan nama tugas: ');
  String title = stdin.readLineSync()?.trim() ?? '';

  if (title.isEmpty) {
    print('Nama tugas tidak boleh kosong.');
    return;
  }

  tasks.add(
    Task(
      id: nextId,
      title: title,
    ),
  );

  print('Tugas berhasil ditambahkan.');
  print('ID tugas: $nextId');

  nextId++;
}

void showTasks() {
  print('\n========== DAFTAR TUGAS ==========');

  if (tasks.isEmpty) {
    print('Belum ada tugas.');
    print('==================================');
    return;
  }

  for (Task task in tasks) {
    String status = task.isCompleted
        ? 'Selesai'
        : 'Belum selesai';

    print('${task.id}. ${task.title} - $status');
  }

  print('==================================');
}

void completeTask() {
  if (tasks.isEmpty) {
    print('\nBelum ada tugas.');
    return;
  }

  print('\n========== SELESAIKAN TUGAS ==========');

  stdout.write('Masukkan ID tugas: ');
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  if (id == null) {
    print('ID harus berupa angka.');
    return;
  }

  Task? task;

  for (Task item in tasks) {
    if (item.id == id) {
      task = item;
      break;
    }
  }

  if (task == null) {
    print('Tugas dengan ID $id tidak ditemukan.');
    return;
  }

  if (task.isCompleted) {
    print('Tugas sudah selesai.');
    return;
  }

  task.isCompleted = true;

  print('Tugas berhasil diselesaikan.');
}

void deleteTask() {
  if (tasks.isEmpty) {
    print('\nBelum ada tugas.');
    return;
  }

  print('\n========== HAPUS TUGAS ==========');

  stdout.write('Masukkan ID tugas yang ingin dihapus: ');
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  if (id == null) {
    print('ID harus berupa angka.');
    return;
  }

  int index = -1;

  for (int i = 0; i < tasks.length; i++) {
    if (tasks[i].id == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Tugas dengan ID $id tidak ditemukan.');
    return;
  }

  String taskTitle = tasks[index].title;

  tasks.removeAt(index);

  print('Tugas "$taskTitle" berhasil dihapus.');
}

void showMenu() {
  print('\n========================================');
  print('             TO-DO LIST APP');
  print('========================================');
  print('1. Tambah Tugas');
  print('2. Lihat Tugas');
  print('3. Selesaikan Tugas');
  print('4. Hapus Tugas');
  print('5. Keluar');
  print('========================================');
}

void main() {
  bool running = true;

  print('Selamat datang di To-Do List App!');

  while (running) {
    showMenu();

    stdout.write('Pilih menu: ');
    String choice = stdin.readLineSync()?.trim() ?? '';

    switch (choice) {
      case '1':
        addTask();
        break;

      case '2':
        showTasks();
        break;

      case '3':
        completeTask();
        break;

      case '4':
        deleteTask();
        break;

      case '5':
        running = false;
        print('\nProgram selesai. Sampai jumpa!');
        break;

      default:
        print('Menu tidak tersedia.');
    }
  }
}
