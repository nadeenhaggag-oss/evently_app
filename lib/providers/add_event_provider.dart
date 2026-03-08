
import 'package:flutter/material.dart';

import '../core/firebase_functions.dart';
import '../models/task_model.dart';

class AddEventProvider extends ChangeNotifier {
  int selectedCategoryIndex = 0;
  DateTime selectedDate = DateTime.now();

  changeDate(DateTime date) {
    selectedDate = date;
    notifyListeners();
  }

  changeCategory(int index) {
    selectedCategoryIndex = index;
    notifyListeners();
  }

  addEvent(TaskModel taskModel) async {
    await FirebaseFunctions.createTask(taskModel);
    notifyListeners();
  }
}
