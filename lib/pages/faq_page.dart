import 'package:cravings/pages/about_app.dart';
import 'package:flutter/material.dart';

class FaqPage extends StatefulWidget {
  const FaqPage({super.key});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 180,
            decoration: const BoxDecoration(
              color: Colors.deepOrangeAccent,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AboutApp()),
                        );
                      },
                    ),
                    const Spacer(),
                    Spacer(),
                    const Text(
                      'FAQ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Spacer(),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(11),
              child: ListView(
                children: [
                  ExpansionTile(
                    title: Text(
                      "How do I place an Order?"
                      "",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Phasellus a justo in justo laoreet gravida. Donec ut orci "
                          "malesuada, elementum nunc non, ultricies libero. Suspendisse "
                          "potenti. Aliquam erat volutpat. Pellentesque habitant morbi "
                          "tristique senectus et netus et malesuada fames ac turpis egestas.",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "Can I cancel my Order after placing it?",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Phasellus a justo in justo laoreet gravida. Donec ut orci "
                          "malesuada, elementum nunc non, ultricies libero. Suspendisse "
                          "potenti. Aliquam erat volutpat. Pellentesque habitant morbi "
                          "tristique senectus et netus et malesuada fames ac turpis egestas.",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "How long does delivery usually take?",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Curabitur imperdiet, nibh sit amet dapibus gravida, lectus erat "
                          "efficitur metus, nec mattis est massa in lorem. Donec sit amet "
                          "justo nec nisl ullamcorper facilisis. Suspendisse a mi vitae "
                          "tellus tincidunt facilisis. Nam vehicula turpis eget nibh euismod, "
                          "sed faucibus magna fermentum. Aenean ac purus at enim facilisis "
                          "eleifend. Phasellus ut quam non nisi scelerisque euismod. Cras "
                          "vitae diam nec libero porttitor sagittis in at sapien. Duis et "
                          "erat nec elit ultrices suscipit non nec lorem.",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "Are there any delivery Fees?",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Curabitur imperdiet, nibh sit amet dapibus gravida, lectus erat "
                          "efficitur metus, nec mattis est massa in lorem. Donec sit amet "
                          "justo nec nisl ullamcorper facilisis. Suspendisse a mi vitae "
                          "tellus tincidunt facilisis. Nam vehicula turpis eget nibh euismod, "
                          "sed faucibus magna fermentum. Aenean ac purus at enim facilisis "
                          "eleifend. Phasellus ut quam non nisi scelerisque euismod. Cras "
                          "vitae diam nec libero porttitor sagittis in at sapien. Duis et "
                          "erat nec elit ultrices suscipit non nec lorem.",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "What payment Methods are available?",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Curabitur imperdiet, nibh sit amet dapibus gravida, lectus erat "
                          "efficitur metus, nec mattis est massa in lorem. Donec sit amet "
                          "justo nec nisl ullamcorper facilisis. Suspendisse a mi vitae.",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "Can I schedule my Order?",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Curabitur imperdiet, nibh sit amet dapibus gravida, lectus erat "
                          "efficitur metus, nec mattis est massa in lorem. Donec sit amet "
                          "justo nec nisl ullamcorper facilisis. Suspendisse a mi vitae "
                          "tellus tincidunt facilisis. Nam vehicula turpis eget nibh euismod, "
                          "sed faucibus magna fermentum. Aenean ac purus at enim facilisis "
                          "eleifend. Phasellus ut quam non nisi scelerisque euismod. Cras "
                          "vitae diam nec libero porttitor sagittis in at sapien. Duis et "
                          "erat nec elit ultrices suscipit non nec lorem.",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "Is there a minimun Order Amount?",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Curabitur imperdiet, nibh sit amet dapibus gravida, lectus erat "
                          "efficitur metus, nec mattis est massa in lorem. Donec sit amet "
                          "justo nec nisl ullamcorper facilisis. Suspendisse a mi vitae "
                          "tellus tincidunt facilisis. Nam vehicula turpis eget nibh euismod, "
                          "sed faucibus magna fermentum. Aenean ac purus at enim facilisis "
                          "eleifend. Phasellus ut quam non nisi scelerisque euismod. Cras "
                          "vitae diam nec libero porttitor sagittis in at sapien. Duis et "
                          "erat nec elit ultrices suscipit non nec lorem.",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "Where can i found my Promo code?",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Curabitur imperdiet, nibh sit amet dapibus gravida, lectus erat ",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "How do I rate a Restaurant?",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Curabitur imperdiet, nibh sit amet dapibus gravida, lectus erat "
                          "efficitur metus, nec mattis est massa in lorem. Donec sit amet "
                          "justo nec nisl ullamcorper facilisis. Suspendisse a mi vitae "
                          "tellus tincidunt facilisis. Nam vehicula turpis eget nibh euismod, "
                          "sed faucibus magna fermentum. Aenean ac purus at enim facilisis "
                          "eleifend. Phasellus ut quam non nisi scelerisque euismod. Cras "
                          "vitae diam nec libero porttitor sagittis in at sapien. Duis et "
                          "erat nec elit ultrices suscipit non nec lorem.",
                        ),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    title: Text(
                      "Can I re-order my previous meal?",

                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                          "Curabitur imperdiet, nibh sit amet dapibus gravida, lectus erat ",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
