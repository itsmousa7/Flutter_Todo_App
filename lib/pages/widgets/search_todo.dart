import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:future_riverpod/pages/providers/search_provider/search_provider.dart';
import 'package:future_riverpod/utils/debounce.dart';

class SearchTodo extends ConsumerStatefulWidget {
  const SearchTodo({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SearchTodoState();
}

class _SearchTodoState extends ConsumerState<SearchTodo> {
  final TextEditingController _controller = TextEditingController();
  final debounce = Debounce(milliseconds: 1000);

  @override
  void dispose() {
    _controller.dispose();
    debounce.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(
        hintText: 'Search',
        border: InputBorder.none,
        filled: true,
      ),
      controller: _controller,
      onChanged: (value) {
        debounce.run(() {
          ref.read(todoSearchProvider.notifier).searchTerm(value.trim());
        });
      },
    );
  }
}
