import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_with_riverpod/task_dailoge.dart';
import 'package:todo_with_riverpod/todo_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final readProvider = ref.read(todoProvider.notifier);
    final tasks = ref.watch(todoProvider);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          '📋 My Tasks',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.greenAccent,
        foregroundColor: Colors.black,
        actions: [
          CircleAvatar(
            backgroundColor: Colors.white,
            radius: 17,
            child: Text(
              tasks.length.toString(),
              style: TextStyle(fontSize: 20),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body:
          tasks.isEmpty
              ? Center(
                child: Text(
                  "No tasks yet! 📝",
                  style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.greenAccent,
                        child: Icon(Icons.task_alt, color: Colors.black),
                      ),
                      title: Text(
                        task.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            task.data,
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          Text(task.time),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.black),
                            onPressed: () {
                              readProvider.forEdit(task);
                              showDialog(
                                context: context,
                                builder: (_) => TaskDialog(id: task.id),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              readProvider.delete(task.id);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent,
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return TaskDialog(id: null);
            },
          );
        },
          child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
