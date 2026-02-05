import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:future_riverpod/pages/providers/count_completed/count_completed.dart';
import 'package:future_riverpod/pages/providers/item_provider/item_provider.dart';
import 'package:future_riverpod/pages/providers/theme/theme_provider.dart';

class TodoHeader extends ConsumerWidget {
  const TodoHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoItemsProvider);
    final completed = ref.watch(countCompletedProvider);
    final theme = ref.watch(themeProvider); 

    final todoCount = todos.length;

    return Row(
      children: [
        const Text(
          'Todo',
          style: TextStyle(fontSize: 40),
        ),
        const SizedBox(width: 8),
        Text('$completed/$todoCount item${todoCount != 1 ? 's' : ''}'),
        const Spacer(),
        IconButton(
          onPressed: () {
            ref.read(themeProvider.notifier).toggleTheme();
          },
          icon: Icon(
            theme == AppTheme.dark
                ? CupertinoIcons.moon_fill
                : CupertinoIcons.sun_max_fill,
          ),
        ),
      ],
    );
  }
}
