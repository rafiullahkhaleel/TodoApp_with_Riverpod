import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_with_riverpod/todo_model.dart';

final todoProvider = StateNotifierProvider<TodoNotifier, List<TodoModel>>((
  red,
) {
  return TodoNotifier();
});

class TodoNotifier extends StateNotifier<List<TodoModel>> {
  TextEditingController nameController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TodoNotifier() : super([]);
  void addTask(String name, String data) {
    if (nameController.text.isEmpty || dateController.text.isEmpty) return;
    state = [
      ...state,
      TodoModel(
        name: name,
        data: data,
        id: DateTime.now().millisecondsSinceEpoch.toDouble(),
      ),
    ];
    nameController.clear();
    dateController.clear();
  }
}
