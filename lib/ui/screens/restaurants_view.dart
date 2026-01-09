import 'package:final_exam/models/restaurant_type.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool showOnlyKhmer = false;

  @override
  Widget build(BuildContext context) {
    // filter rstr card
    List<Restaurant> filteredRestaurants = showOnlyKhmer
        ? widget.restaurants
              .where((r) => r.type == RestaurantType.khmer)
              .toList()
        : widget.restaurants;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // show only kh
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Checkbox(
                  value: showOnlyKhmer,
                  onChanged: (value) {
                    setState(() {
                      showOnlyKhmer = value ?? false;
                    });
                  },
                ),
                SizedBox(width: 10),
                Text("Show only Khmer restaurants"),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: filteredRestaurants.length,
                itemBuilder: (context, index) {
                  final restaurant = filteredRestaurants[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 15),
                    // rstr card
                    child: RestaurantCard(
                      restaurant: restaurant,
                      restaurantType: restaurant.type.name.toUpperCase(),
                      restaurantColors: restaurant.type.color,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  final String restaurantType;
  final Color restaurantColors;
  const RestaurantCard({
    super.key,
    required this.restaurant,
    required this.restaurantType,
    required this.restaurantColors,
  });

  @override
  Widget build(BuildContext context) {
    // card gsture detect
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                RestaurantCommentsView(restaurant: restaurant),
          ),
        ).then((_) {
          // Rebuild the view when returning
          (context as Element).markNeedsBuild();
        });
      },
      child: Container(
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(padding: EdgeInsets.only(left: 10)),
            Container(
              padding: EdgeInsets.only(left: 10, top: 15),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(restaurant.name),
              ),
            ),

            Container(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    width: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      border: Border.all(width: 1, color: Colors.grey),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.star, color: Colors.deepPurple),
                        SizedBox(width: 10),
                        Text(restaurant.averageRating.toStringAsFixed(1)),
                      ],
                    ),
                  ),
                  SizedBox(width: 30),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: restaurantColors,
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(restaurantType),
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
}
