import 'package:cravings/pages/food_type.dart';
import 'package:cravings/pages/restaurant_page.dart';
import 'package:flutter/material.dart';
import 'notification_screen.dart';
import 'filter_screen.dart';
import 'category.dart';

class HomePageContent extends StatefulWidget {
  const HomePageContent({super.key});

  @override
  State<HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {
  int selectedIndex = -1;
  List<int> favoriteIndexes = [];
  final PageController _controller = PageController();
  int _currentPage = 0;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.deepOrangeAccent,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                  bottom: 20,
                  left: 20,
                  top: 20,
                  right: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.location_on),
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              text: "Butwal, Nepal",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                              children: [
                                TextSpan(
                                  text: "\nTilottama 05, Manigram",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Container(
                          margin: EdgeInsets.only(right: 10),
                          padding: EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NotificationScreen(),
                                ),
                              );
                            },
                            icon: Icon(Icons.notification_add_outlined),
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
                    Container(
                      padding: EdgeInsets.all(5),
                      margin: EdgeInsets.only(left: 8, right: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        scrollPadding: EdgeInsets.all(10),
                        decoration: InputDecoration(
                          hintText: "Find Your Meal",
                          hintStyle: TextStyle(fontSize: 18),

                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.deepOrangeAccent,
                            size: 30,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => FilterScreen(),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.tune,
                              color: Colors.deepOrangeAccent,
                            ),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: 10),
          Container(
            margin: EdgeInsets.all(6),
            height: 200,
            width: double.infinity,
            child: Column(
              children: [
                Expanded(
                  child: PageView(
                    controller: _controller,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    children: [
                      _buildFoodCard(
                        imagePath: 'images/pizza.jpg',
                        title: "Buy 1 Pizza, Get 1 Free!",
                        desc:
                            "Double the pizza, double the fun — limited time only.",
                      ),
                      _buildFoodCard(
                        imagePath: 'images/juicy_burger.jpg',
                        title: "Cheesy Burger Combo!",
                        desc:
                            "Get fries and drinks free with every burger combo.",
                      ),
                      _buildFoodCard(
                        imagePath: 'images/fry.jpg',
                        title: "Delicious Pasta Bowl",
                        desc:
                            "Authentic Italian pasta freshly prepared for you.",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return AnimatedContainer(
                duration: Duration(milliseconds: 100),
                margin: EdgeInsets.symmetric(horizontal: 5),
                width: _currentPage == index ? 20 : 10,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? Colors.deepOrangeAccent
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(6),
                ),
              );
            }),
          ),
          SizedBox(height: 20),

          Row(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Categories",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Spacer(),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Category()),
                  );
                },
                child: Text(
                  "See All",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.deepOrangeAccent,
                  ),
                ),
              ),
              SizedBox(width: 20),
            ],
          ),

          SizedBox(height: 5),
          Container(
            margin: EdgeInsets.all(10),
            height: 70,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildCategoryCard("Burger", 0, "images/burger.jpg"),
                _buildCategoryCard("Pizza", 1, "images/pizza.jpg"),
                _buildCategoryCard("Sushi", 2, "images/chicken.jpg"),
                _buildCategoryCard("Pasta", 3, "images/croissiant.jpg"),
                _buildCategoryCard("Fried Chicken", 4, "images/fry.jpg"),
                _buildCategoryCard("Desserts", 5, "images/roti.jpg"),
              ],
            ),
          ),

          SizedBox(height: 10),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Popular Now",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 8),
          Container(
            margin: EdgeInsets.only(left: 7),
            height: 280,

            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildPopularItem(
                    imagePath: 'images/pizza.jpg',
                    title: 'Margherita Pizza',
                    price: '550 Nrs',
                    rating: 4.8,
                    index: 0,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RestaurantPage()),
                      );
                    },
                  ),
                  _buildPopularItem(
                    imagePath: 'images/burger.jpg',
                    title: 'Cheese Burger',
                    price: '450 Nrs',
                    rating: 4.6,
                    index: 1,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RestaurantPage()),
                      );
                    },
                  ),
                  _buildPopularItem(
                    imagePath: 'images/chicken.jpg',
                    title: 'Spicy Noodles',
                    price: '400 Nrs',
                    rating: 4.7,
                    index: 2,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RestaurantPage()),
                      );
                    },
                  ),
                  _buildPopularItem(
                    imagePath: 'images/croissiant.jpg',
                    title: 'Margherita Pizza',
                    price: '550 Nrs',
                    rating: 3.2,
                    index: 3,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RestaurantPage()),
                      );
                    },
                  ),
                  _buildPopularItem(
                    imagePath: 'images/fry.jpg',
                    title: 'Cheese Burger',
                    price: '450 Nrs',
                    rating: 2.4,
                    index: 4,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RestaurantPage()),
                      );
                    },
                  ),
                  _buildPopularItem(
                    imagePath: 'images/juicy_burger.jpg',
                    title: 'Spicy Noodles',
                    price: '400 Nrs',
                    rating: 3.9,
                    index: 5,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RestaurantPage()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          Container(
            margin: EdgeInsets.only(left: 20),
            height: 25,
            child: Text(
              "Nearest Restaurant",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 20,
              ),
            ),
          ),
          SizedBox(height: 5),
          Container(
            margin: EdgeInsets.only(left: 10, top: 10, right: 10),

            child: Column(
              children: [
                _buildNearRest(
                  imagePath: 'images/burger.jpg',
                  title: 'Foodies Hub',
                  distance: '0.5 km',
                  rating: 4.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/chicken.jpg',
                  title: 'Foodies Nepal',
                  distance: '1 km',
                  rating: 3.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/croissiant.jpg',
                  title: 'Food Hub',
                  distance: '0.8 km',
                  rating: 4,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/foods.jpg',
                  title: 'Foodmandu',
                  distance: '0.2 km',
                  rating: 4.9,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/fry.jpg',
                  title: 'cravings',
                  distance: '0.2 km',
                  rating: 4.2,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/juicy_burger.jpg',
                  title: 'Explore Nepal',
                  distance: '0.5 km',
                  rating: 4.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/mushroom.jpg',
                  title: 'Foodies Hub',
                  distance: '0.5 km',
                  rating: 4.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/pikbest.jpg',
                  title: 'Foodies Nepal',
                  distance: '0.5 km',
                  rating: 4.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/pizza.jpg',
                  title: 'Food Hub',
                  distance: '0.5 km',
                  rating: 4.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/roti.jpg',
                  title: 'Foodmandu',
                  distance: '0.5 km',
                  rating: 4.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/sandwich.jpg',
                  title: 'cravings',
                  distance: '0.5 km',
                  rating: 4.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
                _buildNearRest(
                  imagePath: 'images/burger.jpg',
                  title: 'Explore Nepal',
                  distance: '0.5 km',
                  rating: 4.5,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => FoodType()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodCard({
    required String imagePath,
    required String title,
    required String desc,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Container(
        width: 350,
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [Colors.orange.shade200, Colors.orange.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  height: 5,
                  width: 2,
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    desc,
                    style: TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                  SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RestaurantPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrangeAccent,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(
                        "Order Now!",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(String title, int index, String img) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8),

        padding: EdgeInsets.only(right: 20),

        decoration: BoxDecoration(
          color: isSelected ? Colors.deepOrangeAccent : Colors.white,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(60),
            topLeft: Radius.circular(60),
            topRight: Radius.circular(60),
            bottomRight: Radius.circular(60),
          ),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
        ),
        child: Row(
          children: [
            CircleAvatar(radius: 35, backgroundImage: AssetImage(img)),

            SizedBox(width: 10),

            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPopularItem({
    required String imagePath,
    required String title,
    required String price,
    required double rating,
    required int index,
    VoidCallback? onTap,
  }) {
    bool isFav = favoriteIndexes.contains(index);
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          margin: const EdgeInsets.all(10),
          height: 290,
          width: 280,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                child: Image.asset(
                  imagePath,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              Positioned(
                left: 0,
                right: 0,
                top: 150,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            price,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrangeAccent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      Row(
                        children: const [
                          SizedBox(width: 10),
                          Icon(
                            Icons.delivery_dining,
                            color: Colors.deepOrangeAccent,
                            size: 20,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "Free Delivery",
                            style: TextStyle(color: Colors.black, fontSize: 16),
                          ),
                          Spacer(),

                          Icon(
                            Icons.watch,
                            color: Colors.deepOrangeAccent,
                            size: 20,
                          ),
                          SizedBox(width: 2),
                          Text(
                            "30 mins",
                            style: TextStyle(color: Colors.black, fontSize: 16),
                          ),
                          SizedBox(width: 10),
                        ],
                      ),
                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: const [
                          Text(
                            "Pizza",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          Text(
                            "Margherita",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          Text(
                            "Fast Food",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  width: 50,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white.withOpacity(0.9),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.yellow, size: 18),
                      Text(
                        rating.toString(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.deepOrangeAccent : Colors.grey,
                      size: 22,
                    ),

                    onPressed: () {
                      setState(() {
                        if (isFav) {
                          favoriteIndexes.remove(index);
                        } else {
                          favoriteIndexes.add(index);
                        }
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNearRest({
    required String imagePath,
    required String title,
    required String distance,
    required double rating,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: EdgeInsets.all(15),
        margin: EdgeInsets.only(bottom: 10, top: 5, right: 10, left: 5),
        height: 140,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black12, offset: Offset(0, 1))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.favorite_outline,
                        color: Colors.deepOrangeAccent,
                        size: 22,
                      ),
                    ],
                  ),

                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.yellow, size: 25),
                      SizedBox(width: 4),
                      Text(
                        rating.toString(),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.delivery_dining,
                        color: Colors.deepOrangeAccent,
                      ),
                      SizedBox(width: 7),

                      Text("Free Delivery", style: TextStyle(fontSize: 18)),
                      Spacer(),
                      Icon(
                        Icons.timer_outlined,
                        color: Colors.deepOrangeAccent,
                        size: 25,
                      ),
                      SizedBox(width: 5),
                      Text("20-30 Min", style: TextStyle(fontSize: 18)),
                    ],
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
