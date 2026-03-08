import 'package:easy_localization/easy_localization.dart';
import 'package:evently_app/core/firebase_functions.dart';
import 'package:evently_app/providers/FavouritePage_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavouritePage extends StatelessWidget {
  FavouritePage({super.key});

  DateFormat dateFormat = DateFormat('ddMMM');

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FavouritePageProvider()..getFavoriteTasks(),
      builder: (context, child) {
        var provider = Provider.of<FavouritePageProvider>(context);
        var providerWatch = context.watch<FavouritePageProvider>();
        return Column(
          children: [
            Expanded(
              child: provider.isLoading
                  ? Center(child: CircularProgressIndicator())
                  : provider.errorMessage.isNotEmpty
                  ? Center(child: Text(provider.errorMessage))
                  : providerWatch.tasks.isEmpty
                  ? Center(child: Text("No Favorite Tasks"))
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
                              Container(
                                padding: EdgeInsets.all(12),
                                height: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(18),
                                        color: Color(0xFFF0F0F0),
                                      ),
                                      child: Text(
                                        dateFormat.format(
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
                                        borderRadius: BorderRadius.circular(18),
                                        color: Color(0xFFF0F0F0),
                                      ),
                                      child: Row(
                                        children: [
                                          Text(
                                            providerWatch.tasks[index].title,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleMedium,
                                          ),
                                          Spacer(),
                                          GestureDetector(
                                            onTap: () {
                                              var task =
                                                  providerWatch.tasks[index];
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
                            ],
                          ),
                        );
                      },
                      itemCount: providerWatch.tasks.length,
                    ),
            ),
          ],
        );
      },
    );
  }
}
