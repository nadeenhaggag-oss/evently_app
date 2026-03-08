import 'package:easy_localization/easy_localization.dart';
import 'package:evently_app/core/firebase_functions.dart';
import 'package:evently_app/providers/home_page_provider.dart';
import 'package:evently_app/screens/event_details/event_details.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  DateFormat formatter = DateFormat('ddMMM');

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomePageProvider()..getStreamTasks(),
      builder: (context, child) {
        var provider = Provider.of<HomePageProvider>(context);
        var providerWatch = context.watch<HomePageProvider>();
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () {
                      provider.changeCategory(index);
                    },
                    child: Chip(
                      label: Text(provider.categories[index]),
                      backgroundColor: index == provider.selectedCategoryIndex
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
                  itemCount: provider.categories.length,
                ),
              ),
              SizedBox(height: 18),

              Expanded(
                child: provider.isLoading
                    ? Center(child: CircularProgressIndicator())
                    : provider.errorMessage.isNotEmpty
                    ? Center(child: Text(provider.errorMessage))
                    : providerWatch.tasks.isEmpty
                    ? Center(child: Text("No Tasks"))
                    : ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          return SizedBox(
                            height: 210,
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: Image.asset(
                                    "assets/images/${providerWatch.tasks[index].category}.png",
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      EventDetails.routeName,
                                      arguments: providerWatch.tasks[index],
                                    );
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(12),
                                    height: double.infinity,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                            color: Color(0xFFF0F0F0),
                                          ),
                                          child: Text(
                                            formatter.format(
                                              DateTime.fromMillisecondsSinceEpoch(
                                                providerWatch.tasks[index].date,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                            color: Color(0xFFF0F0F0),
                                          ),
                                          child: Row(
                                            children: [
                                              Text(
                                                providerWatch
                                                    .tasks[index]
                                                    .title,
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.titleMedium,
                                              ),
                                              Spacer(),
                                              GestureDetector(
                                                onTap: () {
                                                  var task = providerWatch
                                                      .tasks[index];
                                                  task.isFavorite =
                                                      !task.isFavorite;
                                                  FirebaseFunctions.updateTask(
                                                    task,
                                                  );
                                                },
                                                child: Icon(
                                                  providerWatch
                                                          .tasks[index]
                                                          .isFavorite
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        itemCount: providerWatch.tasks.length,
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
