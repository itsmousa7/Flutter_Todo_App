import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:future_riverpod/models/todo.dart';
import 'package:future_riverpod/pages/providers/enhance_todo_show.dart/show_todo.dart';
import 'package:future_riverpod/pages/providers/item_provider/item_provider.dart';

class TodoItemsDesign extends ConsumerWidget {
  const TodoItemsDesign({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todo = ref.watch(showTodoProvider);
    return ListTile(
      onTap: () {
        showDialog(
          context: context,
          builder: (_) {
            return AlertDialog(content: ConfirmEditingDialog(todo: todo));
          },
        );
      },
      leading: Checkbox(
        value: todo.completed,
        onChanged: (bool? checked) {
          ref.read(todoItemsProvider.notifier).toggleTodo(todo.id);
        },
      ),
      title: Text(todo.desc),
      trailing: IconButton(
        onPressed: () {
          ref.read(todoItemsProvider.notifier).removeTodo(todo.id);
        },
        icon: const Icon(CupertinoIcons.trash),
      ),
    );
  }
}

class ConfirmEditingDialog extends ConsumerStatefulWidget {
  final Todo todo;
  const ConfirmEditingDialog({super.key, required this.todo});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ConfirmEditingDialogState();
}

class _ConfirmEditingDialogState extends ConsumerState<ConfirmEditingDialog> {
  late final TextEditingController _controller;
  bool error = false;
  @override
  void initState() {
    _controller = TextEditingController(text: widget.todo.desc);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: 300,
      child: AlertDialog(
        content: TextField(
          controller: _controller,
          autofocus: true,
          decoration: InputDecoration(
            errorText: error ? 'Value. cannot be empty' : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              error = _controller.text.isEmpty ? true : false;
              if (error) {
                setState(() {});
              } else {
                ref
                    .read(todoItemsProvider.notifier)
                    .editTodo(widget.todo.id, _controller.text);
                Navigator.pop(context);
              }
            },
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }
}
