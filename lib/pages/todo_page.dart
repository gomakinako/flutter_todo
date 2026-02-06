import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../widgets/todo_item.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final List<Todo> todos = [];
  final TextEditingController _controller = TextEditingController();

  void addTodo(String title) {
    if (title.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('TODOが入力されていません'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      todos.add(
        Todo(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: title.trim(),
        ),
      );
    });

    _controller.clear();
  }

  void toggleTodo(String id) {
    setState(() {
      final todo = todos.firstWhere((t) => t.id == id);
      todo.isDone = !todo.isDone;
    });
  }

  void removeTodo(String id) {
    setState(() {
      todos.removeWhere((t) => t.id == id);
    });
  }

  void removeCompletedTodos() {
    setState(() {
      todos.removeWhere((todo) => todo.isDone);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TODO'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: '完了済みを削除',
            onPressed: todos.any((t) => t.isDone)
                ? removeCompletedTodos
                : null,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: addTodo,
                    decoration: const InputDecoration(
                      hintText: '新しいTODOを入力',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => addTodo(_controller.text),
                  child: const Text('ADD'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: todos.map((todo) {
                return TodoItem(
                  todo: todo,
                  onToggle: () => toggleTodo(todo.id),
                  onDelete: () => removeTodo(todo.id),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
