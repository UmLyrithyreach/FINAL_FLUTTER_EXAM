import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantCommentsForm extends StatefulWidget {
  final Restaurant restaurant;
  final Function(int rating, String feedback) onCommentSubmitted;

  const RestaurantCommentsForm({
    super.key,
    required this.restaurant,
    required this.onCommentSubmitted,
  });

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  int? selectedRating;
  final TextEditingController _feedbackController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Form
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'How was your dinner?',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Container(
                  //   padding: const EdgeInsets.symmetric(horizontal: 12),
                  //   decoration: BoxDecoration(
                  //     border: Border.all(color: Colors.grey[300]!),
                  //     borderRadius: BorderRadius.circular(8),
                  //     color: Colors.grey[100],
                  //   ),
                  //   child: DropdownButton<int>(
                  //     isExpanded: true,
                  //     hint: const Text('0'),
                  //     value: selectedRating,
                  //     underline: const SizedBox(),
                  //     items: List.generate(
                  //       5,
                  //       (index) => DropdownMenuItem<int>(
                  //         value: index + 1,
                  //         child: Text('${index + 1}'),
                  //       ),
                  //     ),
                  //     onChanged: (value) {
                  //       setState(() {
                  //         selectedRating = value;
                  //       });
                  //     },
                  //   ),
                  // ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) => GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedRating = index + 1;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Icon(
                            Icons.star,
                            size: 40,
                            color: index < (selectedRating ?? 0)
                                ? Colors.amber
                                : Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    validator: (value) {
                      if (_feedbackController.text.isEmpty) {
                        return "Enter your feedback";
                      }
                      return null;
                    },
                    controller: _feedbackController,
                    maxLength: 50,
                    decoration: InputDecoration(
                      hintText: 'Enter your feedback',
                      border: const UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      counterText: '',
                      errorStyle: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {});
                    },
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      '${_feedbackController.text.length}/50',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.main,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate() &&
                            selectedRating != null) {
                          widget.onCommentSubmitted(
                            selectedRating!,
                            _feedbackController.text,
                          );
                          Navigator.pop(context);
                        }
                      },
                      child: const Text(
                        'Comment',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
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
}
