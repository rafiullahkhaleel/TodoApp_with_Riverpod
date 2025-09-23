import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_with_riverpod/todo_model.dart';

final todoProvider = StateNotifierProvider<TodoNotifier, List<TodoModel>>((
  red,
) {
  return TodoNotifier();
});

class TodoNotifier extends StateNotifier<List<TodoModel>> {
  TodoNotifier() : super([]);
  void addTask(String name, String data) {
    state = [
      ...state,
      TodoModel(
        name: name,
        data: data,
        id: DateTime.now().millisecondsSinceEpoch.toDouble(),
      ),
    ];
  }
}
