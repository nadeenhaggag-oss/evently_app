
import 'package:flutter/material.dart';

import '../core/firebase_functions.dart';
import '../models/task_model.dart';

class EditEventProvider extends ChangeNotifier {
  int selectedCategoryIndex = 0;
  DateTime selectedDate = DateTime.now();

  List<String> categories = [
    "eating",
    "sport",
    "exhibition",
    "bookclub",
    "birthday",
    "gaming",
    "workshop",
    "meeting",
    "holiday",
  ];

  changeDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  changeCategory(int index) {
    selectedCategoryIndex = index;
    notifyListeners();
  }

  void init(TaskModel task) {
    selectedCategoryIndex = categories.indexOf(task.category);
    selectedDate = DateTime.fromMillisecondsSinceEpoch(task.date);
  }

  addEvent(TaskModel taskModel) async {
    await FirebaseFunctions.createTask(taskModel);
    notifyListeners();
  }
}
