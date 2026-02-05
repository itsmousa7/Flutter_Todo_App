import 'package:flutter/material.dart';
import 'package:future_riverpod/pages/widgets/add_todo.dart';
import 'package:future_riverpod/pages/widgets/filter_todo.dart';
import 'package:future_riverpod/pages/widgets/search_todo.dart';
import 'package:future_riverpod/pages/widgets/show_todo.dart';
import 'package:future_riverpod/pages/widgets/todo_header.dart';

class TodosPage extends StatelessWidget {
  const TodosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            TodoHeader(),
            AddTodo(),
            SizedBox(
              height: 20,
            ),
            SearchTodo(),
            SizedBox(
              height: 20,
            ),
            FilterTodo(),
            ShowTodo(),
          ],
        ),
      ),
    );
  }
}
