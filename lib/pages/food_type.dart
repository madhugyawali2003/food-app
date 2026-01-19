import 'package:flutter/material.dart';

class FoodType extends StatefulWidget {
  const FoodType({super.key});

  @override
  State<FoodType> createState() => _FoodTypeState();
}

class _FoodTypeState extends State<FoodType>
    with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> burger = [
    {
      'name': 'Classic Beef Burger',
      'price': 180,
      'image': 'images/juicy_burger.jpg',
    },
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/pikbest.jpg',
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
  final List<Map<String, dynamic>> meal = [
    {'name': 'Meal1', 'price': 180, 'image': 'images/meal1.jpg'},
    {'name': 'Meal2', 'price': 140, 'image': 'images/meal2.jpg'},
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/meal3.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/meal4.jpg'},
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/meal5.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/meal6.jpg'},
  ];
  final List<Map<String, dynamic>> side = [
    {'name': 'Meal1', 'price': 180, 'image': 'images/side1.jpg'},
    {'name': 'Meal2', 'price': 140, 'image': 'images/side2.jpg'},
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/side3.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/side4.jpg'},
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/side5.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/side6.jpg'},
  ];
  final List<Map<String, dynamic>> drinks = [
    {'name': 'Meal1', 'price': 180, 'image': 'images/drink1.jpg'},
    {'name': 'Meal2', 'price': 140, 'image': 'images/drink2.jpg'},
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/drink3.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/drink4.jpg'},
    {
      'name': 'Chicken Crispy Burger',
      'price': 140,
      'image': 'images/drink5.jpg',
    },
    {'name': 'Spicy Fire Burger', 'price': 120, 'image': 'images/drink6.jpg'},
  ];
  Map<int, int> itemCounts = {};
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 280,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('images/pikbest.jpg'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 120),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      IconButton(
                        padding: const EdgeInsets.only(left: 15),
                        icon: Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            color: Colors.deepOrange,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            color: Colors.deepOrange,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.favorite_outline,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Burger King",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 25),
                      const Text("4.8", style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 10),
                      Container(height: 20, width: 2, color: Colors.grey),
                      const SizedBox(width: 5),
                      const Icon(
                        Icons.delivery_dining,
                        color: Colors.deepOrange,
                        size: 28,
                      ),
                      const Text(
                        "Free Delivery",
                        style: TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: 10),
                      Container(height: 20, width: 2, color: Colors.grey),
                      const SizedBox(width: 5),
                      const Icon(
                        Icons.timer,
                        color: Colors.deepOrange,
                        size: 22,
                      ),
                      const Text("20 min", style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.grey.withOpacity(0.4),
                ),
                padding: const EdgeInsets.all(10),
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      child: Row(
                        children: [
                          Container(
                            height: 40,
                            width: 40,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.red,
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              "20%",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Text(
                            "OFF - The King's Combo!",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 50,
                      left: 10,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Get a burger, fries, and drink at 20% off\nfor a limited time!",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepOrangeAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text(
                              "View Offer",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              labelStyle: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              indicatorColor: Colors.deepOrange,
              indicatorWeight: 3,
              tabs: const [
                Tab(text: "Burgers"),
                Tab(text: "Kings Meals"),
                Tab(text: "Fries & Sides"),
                Tab(text: "Drinks"),
              ],
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.85,

              child: TabBarView(
                controller: _tabController,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  GridView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: burger.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),
                    itemBuilder: (context, index) {
                      final item = burger[index];
                      final count = itemCounts[index] ?? 0;

                      return Container(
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
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  item['image'],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['name'],

                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${item['price']} NRS",
                                  style: const TextStyle(
                                    color: Colors.deepOrangeAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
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
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          padding: const EdgeInsets.all(6),
                                          child: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      )
                                    : Container(
                                        decoration: BoxDecoration(
                                          color: Colors.deepOrangeAccent
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.remove,
                                                color: Colors.deepOrangeAccent,
                                                size: 18,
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
                                              "$count",
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.deepOrangeAccent,
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.add,
                                                color: Colors.deepOrangeAccent,
                                                size: 18,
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
                          ],
                        ),
                      );
                    },
                  ),
                  GridView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: meal.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),
                    itemBuilder: (context, index) {
                      final item = meal[index];
                      final count = itemCounts[index] ?? 0;

                      return Container(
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
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  item['image'],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['name'],

                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${item['price']} NRS",
                                  style: const TextStyle(
                                    color: Colors.deepOrangeAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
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
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          padding: const EdgeInsets.all(6),
                                          child: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      )
                                    : Container(
                                        decoration: BoxDecoration(
                                          color: Colors.deepOrangeAccent
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.remove,
                                                color: Colors.deepOrangeAccent,
                                                size: 18,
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
                                              "$count",
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.deepOrangeAccent,
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.add,
                                                color: Colors.deepOrangeAccent,
                                                size: 18,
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
                          ],
                        ),
                      );
                    },
                  ),
                  GridView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: side.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),
                    itemBuilder: (context, index) {
                      final item = side[index];
                      final count = itemCounts[index] ?? 0;

                      return Container(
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
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  item['image'],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['name'],

                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${item['price']} NRS",
                                  style: const TextStyle(
                                    color: Colors.deepOrangeAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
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
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          padding: const EdgeInsets.all(6),
                                          child: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      )
                                    : Container(
                                        decoration: BoxDecoration(
                                          color: Colors.deepOrangeAccent
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.remove,
                                                color: Colors.deepOrangeAccent,
                                                size: 18,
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
                                              "$count",
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.deepOrangeAccent,
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.add,
                                                color: Colors.deepOrangeAccent,
                                                size: 18,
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
                          ],
                        ),
                      );
                    },
                  ),
                  GridView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: drinks.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),
                    itemBuilder: (context, index) {
                      final item = drinks[index];
                      final count = itemCounts[index] ?? 0;

                      return Container(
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
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  item['image'],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['name'],

                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${item['price']} NRS",
                                  style: const TextStyle(
                                    color: Colors.deepOrangeAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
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
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          padding: const EdgeInsets.all(6),
                                          child: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                            size: 18,
                                          ),
                                        ),
                                      )
                                    : Container(
                                        decoration: BoxDecoration(
                                          color: Colors.deepOrangeAccent
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.remove,
                                                color: Colors.deepOrangeAccent,
                                                size: 18,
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
                                              "$count",
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.deepOrangeAccent,
                                              ),
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.add,
                                                color: Colors.deepOrangeAccent,
                                                size: 18,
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
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
