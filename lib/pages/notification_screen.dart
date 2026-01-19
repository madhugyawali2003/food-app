import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> notifications = [
      {
        "title": "Order Confirmed",
        "message":
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
            "Curabitur imperdiet, nibh sit amet ",
        "time": "2 minutes ago",
        "image": "images/pizza.jpg",
      },
      {
        "title": "Special Offer",
        "message":
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
            "Curabitur imperdiet, nibh sit amet ",
        "time": "10 minutes ago",
        "image": "images/chicken.jpg",
      },
      {
        "title": "Delivery Update",
        "message":
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
            "Curabitur imperdiet, nibh sit amet ",
        "time": "25 minutes ago",
        "image": "images/croissiant.jpg",
      },
      {
        "title": "New Arrivals",
        "message":
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
            "Curabitur imperdiet, nibh sit amet ",
        "time": "1 hour ago",
        "image": "images/fry.jpg",
      },
      {
        "title": "App Update",
        "message":
            "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
            "Curabitur imperdiet, nibh sit amet ",
        "time": "Yesterday",
        "image": "images/roti.jpg",
      },
    ];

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
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 80),
                      const Text(
                        'Notifications',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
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

      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];

          return Container(
            height: 161,
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300.withOpacity(0.5),
                  blurRadius: 6,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage(notification["image"]!),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notification["title"]!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        notification["message"]!,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade700,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        notification["time"]!,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
