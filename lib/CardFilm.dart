import 'package:flutter/material.dart';


class Cardfilm extends StatelessWidget {
  final String title;
  final String image;
  final String details;
  final void Function(BuildContext) onDetails;

  const Cardfilm({
    super.key,
    required this.title,
    required this.image,
    required this.details,
    required this.onDetails,
  });

  
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Image.asset("assets/$image", width: double.infinity, height: 200),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('$title', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25)),
                  Icon(Icons.star, size: 30, color: Colors.amber),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () => onDetails(context),
              child: Text('Details'),
            ),
          ],
        ),
      )
    );
  }
}
