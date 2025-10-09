import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:todo_with_riverpod/todo_model.dart';

final todoProvider = StateNotifierProvider<TodoNotifier, List<TodoModel>>((
  red,
) {
  return TodoNotifier();
});

class TodoNotifier extends StateNotifier<List<TodoModel>> {
  TextEditingController nameController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController timeController = TextEditingController();
  TodoNotifier() : super([]);
  void addTask() {
    if (nameController.text.isEmpty ||
        dateController.text.isEmpty ||
        timeController.text.isEmpty) {
      return;
    }
    state = [
      ...state,
      TodoModel(
        name: nameController.text,
        data: dateController.text,
        time: timeController.text,
        id: DateTime.now().millisecondsSinceEpoch.toDouble(),
      ),
    ];
    nameController.clear();
    dateController.clear();
  }

  Future<void> setDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      dateController.text = DateFormat('yMd').format(picked);
    }
  }

  Future<void> setTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      final now = DateTime.now();
      final dt = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );
      timeController.text = DateFormat('jm').format(dt);
    }
  }

  void delete(double id) {
    state.removeWhere((item) {
      return item.id == id;
    });
    state = state.toList();
  }

  bool isEdit = false;
  forEdit(TodoModel item) {
    nameController.text = item.name;
    timeController.text = item.time;
    dateController.text = item.data;
    isEdit = true;
  }

  void edit(double id) {
    state =
        state.map((item) {
          return item.id == id
              ? item.copyWith(
                name: nameController.text,
                time: timeController.text,
                data: dateController.text,
              )
              : item;
        }).toList();
  }
}
