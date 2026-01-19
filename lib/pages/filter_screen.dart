import 'package:flutter/material.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  bool isChecked = false;
  bool isChecked2 = false;
  bool isChecked3 = false;

  int selectedPriceIndex = -1;
  List<String> priceRanges = [
    "\$0-\$100",
    "\$100-\$150",
    "\$150-\$300",
    "\$300-\$500",
    "\$500-\$1000",
    "\$1000+",
  ];

  List<String> categories = [
    "Pizza",
    "Burger",
    "Sushi",
    "Desserts",
    "Drinks",
    "Salads",
    "Steak",
    "Pasta",
    "Ice Cream",
    "Juice",
    "Coffee",
    "Snacks",
  ];
  int selectedCategoryIndex = -1;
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
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(width: 120),
                      const Text(
                        'Filters',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Quick Filter",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),

              Row(
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    size: 20,
                    color: Colors.deepOrangeAccent,
                  ),
                  SizedBox(width: 10),
                  Text(
                    "Restaurant Nearby",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  Spacer(),
                  Checkbox(
                    value: isChecked,
                    onChanged: (bool? newValue) {
                      setState(() {
                        isChecked = newValue!;
                      });
                    },
                    activeColor: Colors.deepOrangeAccent,
                    side: BorderSide(color: Colors.deepOrangeAccent),
                  ),
                ],
              ),
              SizedBox(height: 10),

              Row(
                children: [
                  Icon(
                    Icons.time_to_leave,
                    size: 20,
                    color: Colors.deepOrangeAccent,
                  ),
                  SizedBox(width: 10),
                  Text(
                    "Delivery Time",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  Spacer(),
                  Checkbox(
                    value: isChecked2,
                    onChanged: (bool? newValue) {
                      setState(() {
                        isChecked2 = newValue!;
                      });
                    },
                    activeColor: Colors.deepOrangeAccent,
                    side: BorderSide(color: Colors.deepOrangeAccent),
                  ),
                ],
              ),
              SizedBox(height: 10),

              Row(
                children: [
                  Icon(
                    Icons.star_outline,
                    size: 20,
                    color: Colors.deepOrangeAccent,
                  ),
                  SizedBox(width: 10),
                  Text(
                    "Rating",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  Spacer(),
                  Checkbox(
                    value: isChecked3,
                    onChanged: (bool? newValue) {
                      setState(() {
                        isChecked3 = newValue!;
                      });
                    },
                    activeColor: Colors.deepOrangeAccent,
                    side: BorderSide(color: Colors.deepOrangeAccent),
                  ),
                ],
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  Text(
                    "Price Range",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(priceRanges.length, (index) {
                    bool isSelected = selectedPriceIndex == index;
                    return Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedPriceIndex = index;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.deepOrangeAccent
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.deepOrangeAccent
                                  : Colors.grey,
                            ),
                          ),
                          child: Text(
                            priceRanges[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 2,
                ),
                itemBuilder: (context, index) {
                  bool isSelected = selectedCategoryIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex = index;
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.deepOrangeAccent
                            : Colors.white,
                        border: Border.all(color: Colors.white),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        categories[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 40),
              Center(
                child: SizedBox(
                  height: 60,
                  width: 400,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrangeAccent,
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "Apply Filters",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
