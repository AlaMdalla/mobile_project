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
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Cardfilm(
              title: "House of Dead",
              image: "HouseOfDead.jpg",
              details: "A group of college students fight for survival on a mysterious island. Year: 2003, Genre: Horror",
              onDetails: (ctx) {
                Navigator.push(
                  ctx,
                  MaterialPageRoute(
                    builder: (context) => BuyFilmPage(
                      title: "House of Dead",
                      details: "A group of college students fight for survival on a mysterious island. Year: 2003, Genre: Horror",
                      image: "HouseOfDead.jpg",
                    ),
                  ),
                );
              },
            ),
            Cardfilm(
              title: "Ice Road",
              image: "iceroad.jpg",
              details: "Truckers embark on a dangerous rescue mission over frozen terrain. Year: 2021, Genre: Action",
              onDetails: (ctx) {
                Navigator.push(
                  ctx,
                  MaterialPageRoute(
                    builder: (context) => BuyFilmPage(
                      title: "Ice Road",
                      details: "Truckers embark on a dangerous rescue mission over frozen terrain. Year: 2021, Genre: Action",
                      image: "iceroad.jpg",
                    ),
                  ),
                );
              },
            ),
            Cardfilm(
              title: "The Abyss",
              image: "theabyss.jpg",
              details: "A civilian diving team is enlisted to search for a lost nuclear submarine. Year: 1989, Genre: Sci-Fi",
              onDetails: (ctx) {
                Navigator.push(
                  ctx,
                  MaterialPageRoute(
                    builder: (context) => BuyFilmPage(
                      title: "The Abyss",
                      details: "A civilian diving team is enlisted to search for a lost nuclear submarine. Year: 1989, Genre: Sci-Fi",
                      image: "theabyss.jpg",
                    ),
                  ),
                );
              },
            ),
            Cardfilm(
              title: "The Grudge",
              image: "thegrudge.jpg",
              details: "A curse born of rage passes to each victim. Year: 2004, Genre: Horror",
              onDetails: (ctx) {
                Navigator.push(
                  ctx,
                  MaterialPageRoute(
                    builder: (context) => BuyFilmPage(
                      title: "The Grudge",
                      details: "A curse born of rage passes to each victim. Year: 2004, Genre: Horror",
                      image: "thegrudge.jpg",
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}





