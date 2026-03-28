import 'package:flutter/material.dart';
import '../model/todo.dart';
import '../constants/colors.dart';

class ToDoItem extends StatelessWidget {
  final ToDo todo;
  final Function(ToDo) onToDoChanged;
  final Function(String) onDeleteItem;
  final Function(ToDo) onEditItem; // 🔥 NEW

  const ToDoItem({
    super.key,
    required this.todo,
    required this.onToDoChanged,
    required this.onDeleteItem,
    required this.onEditItem, // 🔥 NEW
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () => onEditItem(todo), // 🔥 EDIT ON LONG PRESS
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ListTile(
          onTap: () => onToDoChanged(todo),

          leading: Icon(
            todo.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
            color: todo.isDone ? tdGreen : tdPrimary,
            size: 28,
          ),

          title: Text(
            todo.todoText,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              decoration: todo.isDone ? TextDecoration.lineThrough : null,
              color: todo.isDone ? Colors.grey : tdBlack,
            ),
          ),

          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// EDIT BUTTON
              IconButton(
                icon: const Icon(Icons.edit),
                color: tdPrimary,
                onPressed: () => onEditItem(todo),
              ),

              /// DELETE
              IconButton(
                icon: const Icon(Icons.delete),
                color: tdRed,
                onPressed: () => onDeleteItem(todo.id),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
