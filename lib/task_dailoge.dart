import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_with_riverpod/todo_provider.dart';

class TaskDialog extends ConsumerWidget {
  final TextEditingController nameController;
  final TextEditingController dateController;
  const TaskDialog({
    super.key,
    required this.nameController,
    required this.dateController,
  });

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final provider = ref.read(todoProvider.notifier);
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            return Dialog(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 10,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        hintText: 'Task Name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      readOnly: false,
                      controller: dateController,
                      decoration: InputDecoration(
                        hintText: 'Date',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text('Cancel'),
                        ),
                        TextButton(onPressed: () {
                           provider.addTask(nameController.text, dateController.text);
                           Navigator.of(context).pop();

                        }, child: Text('Create')),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      child: Icon(Icons.add),
    );
  }
}
