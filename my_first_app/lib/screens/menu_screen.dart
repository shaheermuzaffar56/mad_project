import 'package:flutter/material.dart';

import 'about_screen.dart';
import 'contact_screen.dart';
import '../data/menu_data.dart';
import '../widgets/category_sidebar.dart';
import '../widgets/food_card.dart';

class MenuScreen extends StatefulWidget {
  final VoidCallback onLogout; // runs when the user taps "Log out"

  const MenuScreen({super.key, required this.onLogout});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String selectedCategory = "Burgers";

  // Runs when the user taps a category in the sidebar.
  void selectCategory(String category) {
    // Tapping the category that is already selected does nothing.
    if (category == selectedCategory) return;

    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        title: const Text("🍔  Food House"),
        actions: [
          // The 3-line menu button at the top right
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu),
            itemBuilder: (context) => const [
              PopupMenuItem(value: "Home", child: Text("Home")),
              PopupMenuItem(value: "About", child: Text("About")),
              PopupMenuItem(value: "Contact", child: Text("Contact")),
              PopupMenuItem(value: "Logout", child: Text("Log out")),
            ],
            onSelected: (value) {
              if (value == "About") {
                // Pushes a page on top; its AppBar back arrow calls Navigator.pop.
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              } else if (value == "Contact") {
                // Pushes a page on top; its AppBar back arrow calls Navigator.pop.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactScreen(),
                  ),
                );
              } else if (value == "Logout") {
                widget.onLogout();
              }
            },
          ),
        ],
      ),
      body: Row(
        children: [
          // Left side: category list
          CategorySidebar(
            selectedCategory: selectedCategory,
            onSelected: selectCategory,
          ),

          // Right side: dishes of the selected category
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  selectedCategory,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                // "!" tells Dart this category definitely exists in the menu.
                for (final item in menu[selectedCategory]!)
                  FoodCard(item: item),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
