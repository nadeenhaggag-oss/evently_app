
import 'package:evently_app/providers/auth_provider.dart';
import 'package:evently_app/providers/home_provider.dart';
import 'package:evently_app/screens/add_event/add_event_screen.dart';
import 'package:evently_app/screens/home_screen/tabs/fav_page.dart';
import 'package:evently_app/screens/home_screen/tabs/home_page.dart' show HomePage;
import 'package:evently_app/screens/home_screen/tabs/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "HomeScreen";

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AuthProvider>(context);

    return ChangeNotifierProvider(
      create: (context) => HomeProvider(),
      builder: (context, child) {
        var homeProvider = Provider.of<HomeProvider>(context);
        return Scaffold(
          appBar: AppBar(
            actions: [
              ImageIcon(AssetImage("assets/images/sun.png")),
              SizedBox(width: 12),
              Container(
                height: 34,
                width: 34,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).colorScheme.primary,
                ),
                child: Center(
                  child: Text(
                    "EN",
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                ),
              ),
              SizedBox(width: 12),
            ],
            title: ListTile(
              title: Text(
                "Welcome Back ✨",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              subtitle: Text(
                provider.userModel?.name ?? "NA",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            centerTitle: false,
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.of(context).pushNamed(AddEventScreen.routeName);
            },
            child: Icon(Icons.add, color: Colors.white),
          ),
          bottomNavigationBar: BottomNavigationBar(
            onTap: (value) {
              homeProvider.changeSelectedIndex(value);
            },
            currentIndex: homeProvider.selectedIndex,
            items: [
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/images/home-2.png")),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/images/heart.png")),
                label: "Favorite",
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/images/user.png")),
                label: "Profile",
              ),
            ],
          ),

          body: tabs[homeProvider.selectedIndex],
        );
      },
    );
  }

  List<Widget> tabs = [HomePage(), FavouritePage(), ProfilePage()];
}
