import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_with_riverpod/task_dailoge.dart';
import 'package:todo_with_riverpod/todo_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    TextEditingController nameController = TextEditingController();
    TextEditingController dateController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text('Tasks'), centerTitle: true),
      body: ListView.builder(
        itemCount: ref.watch(todoProvider).length,
        itemBuilder: (context, index) {
          final provider = ref.watch(todoProvider)[index];
          return ListTile(
            title: Text(provider.name),
            subtitle: Text(provider.data),
          );
        },
      ),
      floatingActionButton: TaskDialog(
        nameController: nameController,
        dateController: dateController,
      ),
    );
  }
}
