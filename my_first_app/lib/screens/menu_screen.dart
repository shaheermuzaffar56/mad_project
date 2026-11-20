import 'package:flutter/material.dart';

import '../widgets/food_grid_card.dart';
import 'about_screen.dart';
import 'contact_screen.dart';
import 'dish_detail_screen.dart';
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
            child: CustomScrollView(
              slivers: [
                // CustomScrollView is made of slivers; this adapter holds a normal title.
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      selectedCategory,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // This list builds dish cards one by one as you scroll.
                // This grid builds dish cards one by one as you scroll.
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent:
                              200, // each cell is at most 200 wide
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          mainAxisExtent: 210, // fixed cell height
                        ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DishDetailScreen(
                                item: menu[selectedCategory]![index],
                              ),
                            ),
                          );
                        },
                        child: FoodGridCard(
                          item: menu[selectedCategory]![index],
                        ),
                      ),
                      childCount: menu[selectedCategory]!.length,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
