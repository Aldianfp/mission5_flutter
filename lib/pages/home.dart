import 'package:flutter/material.dart';
import '../models/habbit.dart';
import '../utils/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Habbit> habits = [];

  final titleController = TextEditingController();
  final descController = TextEditingController();

  void addHabit() {
    if (titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Judul tidak boleh kosong")),
      );
      return;
    }

    setState(() {
      habits.add(
        Habbit(
          title: titleController.text,
          description: descController.text,
        ),
      );
    });

    titleController.clear();
    descController.clear();
  }

  void deleteHabit(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Konfirmasi"),
          content: const Text("Apakah Anda yakin ingin menghapus habit ini?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Tutup dialog
              },
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                setState(() {
                  habits.removeAt(index);
                });

                Navigator.pop(context); // Tutup dialog

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Habit berhasil dihapus"),
                  ),
                );
              },
              child: const Text("Ya, Hapus"),
            ),
          ],
        );
      },
    );
  }


  void editHabit(int index) {
    final editTitleController =
    TextEditingController(text: habits[index].title);
    final editDescController =
    TextEditingController(text: habits[index].description);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Habit"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: editTitleController,
                decoration: const InputDecoration(
                  labelText: "Judul Habit",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: editDescController,
                decoration: const InputDecoration(
                  labelText: "Deskripsi",
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              onPressed: () {
                if (editTitleController.text.isEmpty) return;

                setState(() {
                  habits[index].title = editTitleController.text;
                  habits[index].description =
                      editDescController.text;
                });

                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title:Row(
          children: [Image.asset(
            "assets/images/habbitly.png",
            height: 30,
          ),
            const SizedBox(width: 10),
            const Text("Habit List"),],
        )
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: "Judul Habit",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(
                    labelText: "Deskripsi",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                  onPressed: addHabit,
                  child: const Text("Simpan"),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: habits.length,
              itemBuilder: (context, index) {
                return Card(
                  margin:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: ListTile(
                    title: Text(habits[index].title),
                    subtitle: Text(habits[index].description),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit,
                              color: Colors.blue),
                          onPressed: () => editHabit(index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete,
                              color: Colors.red),
                          onPressed: () => deleteHabit(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Image.asset(
                  "assets/images/habbitly.png",
                  height: 40,
                ),
                const SizedBox(height: 5),
                const Text("Habitly"),
                const Text("Jl. Sehat No.10"),
                const Text("08123456789"),
                const Text("PT Habit Sejahtera"),
                const Text("Komunitas Produktif"),
                const Text("Owner: Aldian"),
              ],
            ),
          )
        ],
      ),
    );
  }
}
