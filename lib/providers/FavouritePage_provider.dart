import 'dart:async';
import 'package:flutter/material.dart';

import '../core/firebase_functions.dart';
import '../models/task_model.dart';

class FavouritePageProvider extends ChangeNotifier {
  bool isLoading = false;
  String errorMessage = "";
  List<TaskModel> tasks = [];
  StreamSubscription? streamSubscription;

  getFavoriteTasks() {
    if (streamSubscription != null) streamSubscription!.cancel();
    streamSubscription = FirebaseFunctions.getFavoriteTasks().listen((event) {
      tasks = event.docs.map((e) => e.data()).toList();
      notifyListeners();
    });
  }
}
