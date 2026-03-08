import 'package:easy_localization/easy_localization.dart' show DateFormat;
import 'package:evently_app/core/my_theme.dart';
import 'package:evently_app/models/task_model.dart';
import 'package:evently_app/screens/edit_event/edit_event.dart';
import 'package:flutter/material.dart';

import '../../core/firebase_functions.dart';

class EventDetails extends StatelessWidget {
  static const String routeName = "EventDetails";

  EventDetails({super.key});

  DateFormat formatter = DateFormat('ddMMM');

  @override
  Widget build(BuildContext context) {
    final TaskModel task =
        ModalRoute.of(context)!.settings.arguments as TaskModel;

    return Scaffold(
      backgroundColor: MyThemeData.lightTheme.colorScheme.surface,
      appBar: AppBar(
        title: Text(
          "Event Details",
          style: TextStyle(
            color: Color(0xFF5669FF),
            fontSize: 22,
            fontWeight: FontWeight.w400,
          ),
        ),
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back),
          color: MyThemeData.lightTheme.colorScheme.primary,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                EditEvent.routeName,
                arguments: task,
              );
            },
            icon: Icon(Icons.edit_outlined),
            color: MyThemeData.lightTheme.colorScheme.primary,
          ),
          IconButton(
            onPressed: () {
              FirebaseFunctions.deleteTask(task);
              Navigator.pop(context);
            },
            icon: Icon(Icons.delete_outline),
            color: Colors.red,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                "assets/images/${task.category}.png",
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            SizedBox(height: 16),
            Text(
              task.title,
              style: TextStyle(
                color: Color(0xFF5669FF),
                fontSize: 24,
                fontWeight: FontWeight.w400,
              ),
            ),
            Card(
              color: Colors.white,
              margin: EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Color(0xFF5669FF), width: 1),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xFF5669FF),
                      ),
                      width: 46,
                      height: 46,
                      child: Icon(
                        Icons.calendar_month_outlined,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Text(
                          formatter.format(
                            DateTime.fromMillisecondsSinceEpoch(task.date),
                          ),
                          style: TextStyle(color: Colors.black, fontSize: 18),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 200,
              child: Card(
                color: Colors.white,
                shadowColor: Colors.transparent,
                margin: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Description\n${task.description}",
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
