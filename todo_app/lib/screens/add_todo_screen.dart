import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = Provider.of<TodoProvider>(context).history;

    return Scaffold(
      appBar: AppBar(
        title: const Text("📜 History"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: history.isEmpty
          ? const Center(child: Text("Belum ada tugas selesai 💡"))
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final todo = history[index];
                return ListTile(
                  leading: const Icon(Icons.check_circle, color: Colors.pink),
                  title: Text(
                    todo.title,
                    style: const TextStyle(
                      decoration: TextDecoration.lineThrough,
                      fontSize: 16,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
