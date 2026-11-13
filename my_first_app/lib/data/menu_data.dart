import 'package:flutter/material.dart';

import '../models/food_item.dart';

// Category name -> list of dishes in that category.
const Map<String, List<FoodItem>> menu = {
  "Burgers": [
    FoodItem(
      name: "Zinger Burger",
      description: "Crispy chicken burger with cheese and sauce",
      price: "Rs. 450",
      emoji: "🍔",
    ),
    FoodItem(
      name: "Beef Burger",
      description: "Juicy beef patty with fresh vegetables",
      price: "Rs. 500",
      emoji: "🥩",
    ),
    FoodItem(
      name: "Chicken Burger",
      description: "Crispy chicken with lettuce and sauce",
      price: "Rs. 400",
      emoji: "🍗",
    ),
    FoodItem(
      name: "BBQ Burger",
      description: "Beef patty with smoky barbecue sauce",
      price: "Rs. 550",
      emoji: "🍔",
    ),
    FoodItem(
      name: "Cheese Burger",
      description: "Burger with melted cheese",
      price: "Rs. 480",
      emoji: "🧀",
    ),
  ],
  "Pizza": [
    FoodItem(
      name: "Chicken Pizza",
      description: "Chicken, cheese and special pizza sauce",
      price: "Rs. 900",
      emoji: "🍕",
    ),
    FoodItem(
      name: "Cheese Pizza",
      description: "Extra cheese with delicious pizza sauce",
      price: "Rs. 800",
      emoji: "🧀",
    ),
    FoodItem(
      name: "Pepperoni Pizza",
      description: "Classic pizza topped with pepperoni",
      price: "Rs. 950",
      emoji: "🍕",
    ),
    FoodItem(
      name: "Vegetable Pizza",
      description: "Fresh vegetables with cheese and sauce",
      price: "Rs. 850",
      emoji: "🥦",
    ),
    FoodItem(
      name: "BBQ Chicken Pizza",
      description: "Chicken pizza with smoky barbecue sauce",
      price: "Rs. 1000",
      emoji: "🍗",
    ),
  ],
  "Drinks": [
    FoodItem(
      name: "Coca Cola",
      description: "Chilled soft drink",
      price: "Rs. 100",
      emoji: "🥤",
    ),
    FoodItem(
      name: "Fresh Juice",
      description: "Freshly prepared fruit juice",
      price: "Rs. 200",
      emoji: "🍹",
    ),
    FoodItem(
      name: "Lemonade",
      description: "Refreshing fresh lemon drink",
      price: "Rs. 150",
      emoji: "🍋",
    ),
    FoodItem(
      name: "Mango Shake",
      description: "Sweet mango blended with milk",
      price: "Rs. 250",
      emoji: "🥭",
    ),
    FoodItem(
      name: "Iced Tea",
      description: "Chilled tea with a hint of lemon",
      price: "Rs. 180",
      emoji: "🧋",
    ),
  ],
  "Desserts": [
    FoodItem(
      name: "Ice Cream",
      description: "Cold and creamy vanilla ice cream",
      price: "Rs. 250",
      emoji: "🍦",
    ),
    FoodItem(
      name: "Brownie",
      description: "Warm chocolate brownie",
      price: "Rs. 300",
      emoji: "🍫",
    ),
    FoodItem(
      name: "Cheesecake",
      description: "Creamy cheesecake with a biscuit base",
      price: "Rs. 400",
      emoji: "🍰",
    ),
    FoodItem(
      name: "Gulab Jamun",
      description: "Sweet milk dumplings in syrup",
      price: "Rs. 250",
      emoji: "🍩",
    ),
    FoodItem(
      name: "Chocolate Cake",
      description: "Soft cake with rich chocolate",
      price: "Rs. 350",
      emoji: "🎂",
    ),
  ],
};

// Category name -> icon shown in the sidebar.
const Map<String, IconData> categoryIcons = {
  "Burgers": Icons.lunch_dining,
  "Pizza": Icons.local_pizza,
  "Drinks": Icons.local_drink,
  "Desserts": Icons.icecream,
};
