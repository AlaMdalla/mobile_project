import 'package:flutter/material.dart';
import 'package:demo/SignUpPage.dart';

class BuyFilmPage extends StatelessWidget {
  final String title;
  final String details;
  final String image;

  const BuyFilmPage({super.key, required this.title, required this.details, required this.image});

  @override
  Widget build(BuildContext context) {
    // Attempt to parse details string for year, genre, and description
    String year = '';
    String genre = '';
    String description = details;
    final yearMatch = RegExp(r'Year: (\d{4})').firstMatch(details);
    final genreMatch = RegExp(r'Genre: ([^\"]+)').firstMatch(details);
    if (yearMatch != null) year = yearMatch.group(1) ?? '';
    if (genreMatch != null) genre = genreMatch.group(1) ?? '';
    // Remove year/genre from description
    description = description.replaceAll(RegExp(r'Year: \d{4},?'), '').replaceAll(RegExp(r'Genre: [^\"]+'), '').trim();

    return Scaffold(
      appBar: AppBar(title: Text('Buy $title')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/$image",
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 16),
              Text(title, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              if (year.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text('Year: $year', style: TextStyle(fontSize: 18, color: Colors.grey[700])),
                ),
              if (genre.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text('Genre: $genre', style: TextStyle(fontSize: 18, color: Colors.grey[700])),
                ),
              SizedBox(height: 16),
              Text(description, style: TextStyle(fontSize: 18)),
              SizedBox(height: 32),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SignUpPage(),
                      ),
                    );
                  },
                  child: Text('Buy Now'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
