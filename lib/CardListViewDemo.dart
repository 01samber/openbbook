import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

/*
---------------------------------------------------------
 CARD LISTVIEW DEMO
---------------------------------------------------------
✔ Displays a list of items using ListView.builder
✔ Each item is a Card with title, subtitle, image, and rating bar
✔ Useful for learning ListView, Cards, Column, and external packages
✔ Fully commented for exam preparation
---------------------------------------------------------
*/

class CardListViewDemo extends StatefulWidget {
  const CardListViewDemo({super.key});

  @override
  State<CardListViewDemo> createState() => _CardListViewDemoState();
}

class _CardListViewDemoState extends State<CardListViewDemo> {
  // -------------------------------
  // DATA SOURCE
  // -------------------------------
  final List<Map<String, String>> data = [
    {"Title": "Item 1", "SubTitle": "7"},
    {"Title": "Item 2", "SubTitle": "10"},
    {"Title": "Item 3", "SubTitle": "3"},
    {"Title": "Item 4", "SubTitle": "55"},
  ];

  // -------------------------------
  // STORE RATINGS FOR EACH ITEM
  // -------------------------------
  final Map<int, double> ratings = {}; // key = index, value = rating

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Card ListView Demo'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: ListView.builder(
        itemCount: data.length, // Number of items in list
        itemBuilder: (context, index) {
          return Column(
            children: [
              const SizedBox(height: 10), // Space between cards
              SizedBox(
                width: 400,
                height: 120, // Increase height to fit rating bar
                child: Card(
                  color: Colors.brown, // Card background color
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        // -------------------------------
                        // LEADING IMAGE
                        // -------------------------------
                        Image.network(
                          'https://picsum.photos/250?image=${index + 10}',
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(width: 12),
                        // -------------------------------
                        // TITLE, SUBTITLE & RATING BAR
                        // -------------------------------
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                data[index]["Title"]!,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                              Text(
                                data[index]["SubTitle"]!,
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 14),
                              ),
                              const SizedBox(height: 8),
                              // -------------------------------
                              // RATING BAR
                              // -------------------------------
                              RatingBar.builder(
                                initialRating: ratings[index] ?? 3,
                                minRating: 1,
                                direction: Axis.horizontal,
                                itemCount: 5,
                                itemSize: 18,
                                itemBuilder: (context, _) => const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                ),
                                onRatingUpdate: (value) {
                                  setState(() {
                                    ratings[index] = value;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/*
---------------------------------------------------------
EXAM QUESTIONS / TASKS FOR CARD LISTVIEW DEMO
---------------------------------------------------------
Q1: How do you create a scrollable list in Flutter?
A1: Use ListView.builder with itemCount and itemBuilder.

Q2: How do you wrap a ListTile in a Card?
A2: Use the Card widget as a parent of ListTile.

Q3: How do you display network images in a ListTile?
A3: Use Image.network() inside leading or trailing property.

Q4: How do you add spacing between cards?
A4: Use SizedBox(height: x) between items in Column.

Q5: How to customize the background color of a Card?
A5: Use color property of Card widget.

Q6: How to add rating stars using an external package?
A6: Use flutter_rating_bar package and RatingBar.builder().

Q7: How to dynamically update the image for each item?
A7: Use index in Image.network() or a list of URLs.

Q8: How to store ratings for each card?
A8: Use a Map<int, double> and update it inside onRatingUpdate.
---------------------------------------------------------
*/
