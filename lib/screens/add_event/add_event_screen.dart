
import 'package:evently_app/models/task_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../providers/add_event_provider.dart';

class AddEventScreen extends StatelessWidget {
  static const String routeName = "AddEventScreen";

  AddEventScreen({super.key});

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

    return ChangeNotifierProvider(
      create: (context) => AddEventProvider(),
      builder: (context, child) {
        var provider = Provider.of<AddEventProvider>(context);
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "Add Event",
              style: Theme.of(context).textTheme.bodySmall,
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
                          provider.selectedDate.toString().substring(0, 10),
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
                        provider.addEvent(
                          TaskModel(
                            title: titleController.text,
                            userId: FirebaseAuth.instance.currentUser!.uid,
                            description: descriptionController.text,
                            category:
                                categories[provider.selectedCategoryIndex],
                            date: provider.selectedDate.millisecondsSinceEpoch,
                          ),
                        );

                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(
                        "Add Event",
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
