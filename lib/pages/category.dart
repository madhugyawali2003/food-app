import 'package:cravings/pages/food_type.dart';
import 'package:flutter/material.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  final List<Map<String, dynamic>> burgers = [
    {
      'name': 'Classic Beef Burger',
      'price': 180,
      'image': 'images/juicy_burger.jpg',
    },
    {
      'name': 'Double Cheese Burger',
      'price': 160,
      'image': 'images/burger.jpg',
    },
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/pikbest.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/sandwich.jpg'},
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/juicy_burger.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/pikbest.jpg'},
    {
      'name': 'Classic Beef Burger',
      'price': 180,
      'image': 'images/juicy_burger.jpg',
    },
    {
      'name': 'Double Cheese Burger',
      'price': 160,
      'image': 'images/burger.jpg',
    },
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/pikbest.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/sandwich.jpg'},
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/juicy_burger.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/pikbest.jpg'},
  ];

  Map<int, int> itemCounts = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.deepOrangeAccent,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: Container(
                          height: 25,
                          width: 30,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(10),
                          ),

                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(width: 17),
                      const Text(
                        'Burgers',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 160),
                      IconButton(
                        icon: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(10),
                          ),

                          child: const Icon(
                            Icons.search,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      SizedBox(width: 5),
                      IconButton(
                        icon: Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(10),
                          ),

                          child: const Icon(
                            Icons.filter_alt,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: GridView.builder(
          itemCount: burgers.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 15,
            childAspectRatio: 0.8,
          ),
          itemBuilder: (context, index) {
            final burger = burgers[index];
            final count = itemCounts[index] ?? 0;

            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FoodType()),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 5,
                      spreadRadius: 2,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Center(child: Image.asset(burger['image'], height: 135)),
                    const SizedBox(height: 10),
                    Text(
                      burger['name'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${burger['price']} NRS",
                          style: const TextStyle(
                            color: Colors.deepOrangeAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        count == 0
                            ? GestureDetector(
                                onTap: () {
                                  setState(() {
                                    itemCounts[index] = 1;
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.deepOrangeAccent,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: const EdgeInsets.all(6),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              )
                            : Container(
                                decoration: BoxDecoration(
                                  color: Colors.deepOrangeAccent.withOpacity(
                                    0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.remove,
                                        color: Colors.deepOrangeAccent,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (itemCounts[index]! > 1) {
                                            itemCounts[index] =
                                                itemCounts[index]! - 1;
                                          } else {
                                            itemCounts.remove(index);
                                          }
                                        });
                                      },
                                    ),
                                    Text(
                                      '$count',
                                      style: const TextStyle(
                                        color: Colors.deepOrangeAccent,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add,
                                        color: Colors.deepOrangeAccent,
                                        size: 20,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          itemCounts[index] =
                                              itemCounts[index]! + 1;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                      ],
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
