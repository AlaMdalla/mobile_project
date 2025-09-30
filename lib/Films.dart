import 'package:flutter/material.dart';
import 'package:demo/CardFilm.dart';
import 'package:demo/BuyFilmPage.dart';





class MyFilms extends StatefulWidget {
  const MyFilms({super.key});

  @override
  State<MyFilms> createState() => _MyFilmsStateState();
}

class _MyFilmsStateState extends State<MyFilms> {
  @override
  Widget build(BuildContext context) {
    final films = [
      {
        'title': "House of Dead",
        'image': "HouseOfDead.jpg",
        'details': "A group of college students fight for survival on a mysterious island. Year: 2003, Genre: Horror",
      },
      {
        'title': "Ice Road",
        'image': "iceroad.jpg",
        'details': "Truckers embark on a dangerous rescue mission over frozen terrain. Year: 2021, Genre: Action",
      },
      {
        'title': "The Abyss",
        'image': "theabyss.jpg",
        'details': "A civilian diving team is enlisted to search for a lost nuclear submarine. Year: 1989, Genre: Sci-Fi",
      },
      {
        'title': "The Grudge",
        'image': "thegrudge.jpg",
        'details': "A curse born of rage passes to each victim. Year: 2004, Genre: Horror",
      },
    ];
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: films.length,
          itemBuilder: (context, index) {
            final film = films[index];
            return Cardfilm(
              title: film['title']!,
              image: film['image']!,
              details: film['details']!,
              onDetails: (ctx) {
                Navigator.push(
                  ctx,
                  MaterialPageRoute(
                    builder: (context) => BuyFilmPage(
                      title: film['title']!,
                      details: film['details']!,
                      image: film['image']!,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}





