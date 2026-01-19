import 'package:cravings/pages/cart_page.dart';
import 'package:flutter/material.dart';

class RestaurantPage extends StatefulWidget {
  const RestaurantPage({super.key});

  @override
  State<RestaurantPage> createState() => _RestaurantPageState();
}

class _RestaurantPageState extends State<RestaurantPage> {
  int selectedSize = 1;
  List<String> selectedIngredients = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(25),
        child: SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepOrangeAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
            child: Row(
              children: const [
                Text(
                  "Add to Cart",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Spacer(),
                Text(
                  "Rs 120",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 355,
            backgroundColor: Colors.deepOrange,
            iconTheme: const IconThemeData(color: Colors.white, size: 26),

            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('images/pizza.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 100, left: 10),
                    child: Row(
                      children: [
                        Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: Container(
                            margin: const EdgeInsets.only(bottom: 200),
                            height: 35,
                            width: 35,
                            decoration: BoxDecoration(
                              color: Colors.deepOrange,
                              borderRadius: BorderRadius.circular(20),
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
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: 100,
            height: 8,
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.4),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        Row(
          children: [
            const Text(
              "Margherita Pizza",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.remove_outlined),
            ),
            const Text("1", style: TextStyle(fontSize: 20)),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add_circle, color: Colors.deepOrange),
            ),
          ],
        ),

        const SizedBox(height: 20),
        Row(
          children: const [
            Icon(Icons.store, color: Colors.deepOrange, size: 30),
            SizedBox(width: 5),
            Text("Pizza Hut", style: TextStyle(fontSize: 20)),
          ],
        ),

        const SizedBox(height: 25),
        Row(
          children: [
            const SizedBox(width: 5),
            const Icon(Icons.star, color: Colors.orange, size: 25),
            const SizedBox(width: 5),
            const Text("4.8", style: TextStyle(fontSize: 22)),
            const SizedBox(width: 20),
            Container(height: 20, width: 2, color: Colors.grey),
            const SizedBox(width: 15),
            const Icon(Icons.timer, color: Colors.red, size: 25),
            const SizedBox(width: 5),
            const Text("20-25 mins", style: TextStyle(fontSize: 22)),
            const SizedBox(width: 20),
            Container(height: 20, width: 2, color: Colors.grey),
            const SizedBox(width: 15),
            const Icon(
              Icons.local_fire_department,
              color: Colors.red,
              size: 25,
            ),
            const SizedBox(width: 5),
            const Text("124 Kcal", style: TextStyle(fontSize: 22)),
          ],
        ),

        const SizedBox(height: 20),
        const Text(
          "Description",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
        ),
        const SizedBox(height: 8),
        RichText(
          text: TextSpan(
            text:
                "Classic Pepperoni pizza topped with fresh mozzarella, rich tomato sauce, and basil leaves. ",
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 16,
              height: 1.6,
            ),
            children: const [
              TextSpan(
                text: "... see more",
                style: TextStyle(
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
        const Text(
          "Choose Size",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _sizeOption("Small", "Rs. 90", 0),
            _sizeOption("Medium", "Rs. 110", 1),
            _sizeOption("Large", "Rs. 150", 2),
          ],
        ),

        const SizedBox(height: 22),
        const Text(
          "Add Ingredients",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),

        _ingredientTile("Chicken", "Rs. 40", "images/chicken.jpg"),
        _ingredientTile("Mushroom", "Rs. 10", "images/mushroom.jpg"),
        _ingredientTile("Thai Sauce", "Rs. 40", "images/croissiant.jpg"),

        const SizedBox(height: 25),
        Row(
          children: const [
            Text(
              "Latest Reviews",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Spacer(),
            Text(
              "See All",
              style: TextStyle(fontSize: 20, color: Colors.deepOrangeAccent),
            ),
            SizedBox(width: 10),
          ],
        ),
        const SizedBox(height: 15),

        _reviewCard(
          "Kareem Saad",
          "One of the best pizzas I've ever had! Perfect crust & flavour.Good taste but I wish the crust was a bit thinner.One of the best pizzas I've ever had! Perfect crust & flavour",
          "images/man.jpg",
          rating: 4.5,
        ),
        const SizedBox(height: 20),

        _reviewCard(
          "Nelly Reda",
          "Good taste but I wish the crust was a bit thinner.One of the best pizzas I've ever had! Perfect crust & flavour",
          "images/women.jpg",
          rating: 3,
        ),
      ],
    );
  }

  Widget _sizeOption(String label, String price, int index) {
    bool isSelected = selectedIngredients.contains(label);
    return GestureDetector(
      onTap: () => setState(() => selectedSize = index),
      child: Container(
        width: 110,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          border: Border.all(color: Colors.transparent),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => setState(() {
                isSelected
                    ? selectedIngredients.remove(label)
                    : selectedIngredients.add(label);
              }),
              child: Container(
                height: 26,
                width: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? Colors.deepOrangeAccent : Colors.white,
                  border: Border.all(color: Colors.deepOrangeAccent),
                ),
                child: isSelected
                    ? Icon(Icons.circle, size: 18, color: Colors.white)
                    : SizedBox.shrink(),
              ),
            ),
            SizedBox(height: 10),
            Text(label, style: TextStyle(fontSize: 18)),
            SizedBox(height: 5),
            Text(
              price,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ingredientTile(String name, String price, String imagePath) {
    bool isSelected = selectedIngredients.contains(name);

    return Container(
      margin: EdgeInsets.only(bottom: 15, top: 5),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade200,
      ),
      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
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
                Text(
                  name,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 4),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: () => setState(() {
              isSelected
                  ? selectedIngredients.remove(name)
                  : selectedIngredients.add(name);
            }),
            child: Container(
              height: 26,
              width: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? Colors.deepOrangeAccent : Colors.white,
                border: Border.all(color: Colors.deepOrangeAccent),
              ),
              child: isSelected
                  ? Icon(Icons.circle, size: 18, color: Colors.white)
                  : SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _reviewCard(
    String name,
    String review,
    String imagePath, {
    double rating = 5,
  }) {
    List<Widget> buildStars(double rating) {
      List<Widget> stars = [];
      for (int i = 1; i <= 5; i++) {
        if (i <= rating) {
          stars.add(Icon(Icons.star, color: Colors.orange, size: 18));
        } else {
          stars.add(Icon(Icons.star_border, color: Colors.orange, size: 18));
        }
      }
      return stars;
    }

    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(backgroundImage: AssetImage(imagePath), radius: 30),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 6),
                    Row(children: buildStars(rating)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Text(
            review,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14,
              height: 1.4,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
