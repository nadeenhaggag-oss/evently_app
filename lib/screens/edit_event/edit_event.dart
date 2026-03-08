
import 'package:evently_app/core/firebase_functions.dart';
import 'package:evently_app/models/task_model.dart';
import 'package:evently_app/providers/edit_event_provider.dart';
import 'package:evently_app/screens/home_screen/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart' show GoogleFonts;
import 'package:provider/provider.dart' show ChangeNotifierProvider, Provider;

class EditEvent extends StatelessWidget {
  static const String routeName = "EditEvent";

  EditEvent({super.key});

  @override
  var titleController = TextEditingController();
  var descriptionController = TextEditingController();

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

  @override
  Widget build(BuildContext context) {
    final TaskModel task =
        ModalRoute.of(context)!.settings.arguments as TaskModel;
    if (titleController.text.isEmpty) {
      titleController.text = task.title;
    }
    if (descriptionController.text.isEmpty) {
      descriptionController.text = task.description;
    }

    return ChangeNotifierProvider(
      create: (context) => EditEventProvider()..init(task),
      builder: (context, child) {
        var provider = Provider.of<EditEventProvider>(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "Edit Event",
              style: TextStyle(
                color: Color(0xFF5669FF),
                fontSize: 22,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      "assets/images/${categories[provider.selectedCategoryIndex]}.png",
                    ),
                  ),

                  SizedBox(height: 18),
                  SizedBox(
                    height: 40,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => GestureDetector(
                        onTap: () {
                          provider.changeCategory(index);
                        },
                        child: Chip(
                          label: Text(categories[index]),
                          backgroundColor:
                              index == provider.selectedCategoryIndex
                              ? Theme.of(context).colorScheme.primary
                              : Colors.transparent,
                          labelStyle: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: index == provider.selectedCategoryIndex
                                ? Colors.white
                                : Colors.black,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                      ),
                      separatorBuilder: (c, i) {
                        return SizedBox(width: 12);
                      },
                      itemCount: categories.length,
                    ),
                  ),
                  SizedBox(height: 18),
                  Text("Title"),
                  SizedBox(height: 4),
                  TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      hint: Text("Title"),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  Text("Description"),
                  SizedBox(height: 4),
                  TextField(
                    maxLines: 5,
                    controller: descriptionController,
                    textAlign: TextAlign.start,
                    decoration: InputDecoration(
                      hint: Container(child: Text("Event Description")),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Event Date",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 12),
                      GestureDetector(
                        onTap: () async {
                          DateTime? chosenDate = await showDatePicker(
                            context: context,
                            initialDate: provider.selectedDate,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(Duration(days: 365)),
                          );

                          provider.changeDate(chosenDate ?? DateTime.now());
                        },
                        child: Text(
                          provider.selectedDate == null
                              ? "Select Date"
                              : provider.selectedDate.toString().substring(
                                  0,
                                  10,
                                ),
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 18),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        FirebaseFunctions.updateTask(
                          TaskModel(
                            title: titleController.text,
                            description: descriptionController.text,
                            category:
                                categories[provider.selectedCategoryIndex],
                            date: provider.selectedDate.millisecondsSinceEpoch,
                            userId: FirebaseAuth.instance.currentUser!.uid,
                            id: task.id,
                          ),
                        );
                        Navigator.pushNamed(context, HomeScreen.routeName);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        "Update Event",
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
