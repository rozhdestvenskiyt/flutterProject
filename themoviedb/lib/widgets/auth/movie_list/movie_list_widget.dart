import 'package:flutter/material.dart';

class Movie {
  final int? id;
  final String imageName;
  final String title;
  final String time;
  final String description;

  Movie({
    required this.id,
    required this.imageName,
    required this.title,
    required this.time,
    required this.description,
  });
}

class MovieListWidget extends StatefulWidget {
  MovieListWidget({Key? key}) : super(key: key);

  @override
  State<MovieListWidget> createState() => _MovieListWidgetState();
}

class _MovieListWidgetState extends State<MovieListWidget> {
  final _movies = [
    Movie(
      id: 1,
      imageName: 'images/Mortal.png',
      title: 'Смертельная битва',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 2,
      imageName: 'images/Mortal.png',
      title: 'Прибытие',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 3,
      imageName: 'images/Mortal.png',
      title: 'Назад в будущее 1',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 4,
      imageName: 'images/Mortal.png',
      title: 'Назад в будущее 2',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 5,
      imageName: 'images/Mortal.png',
      title: 'Назад в будущее 3',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 6,
      imageName: 'images/Mortal.png',
      title: 'Первому игроку приготовится',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 7,
      imageName: 'images/Mortal.png',
      title: 'Пиксели',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 8,
      imageName: 'images/Mortal.png',
      title: 'Человек паук',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 9,
      imageName: 'images/Mortal.png',
      title: 'Мстители',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 10,
      imageName: 'images/Mortal.png',
      title: 'Форд против феррари',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 11,
      imageName: 'images/Mortal.png',
      title: 'Лига справедливости',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 12,
      imageName: 'images/Mortal.png',
      title: 'Человек из стали',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 13,
      imageName: 'images/Mortal.png',
      title: 'В бой идут одни старики',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 14,
      imageName: 'images/Mortal.png',
      title: 'Дона',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 15,
      imageName: 'images/Mortal.png',
      title: 'Сваты',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
    Movie(
      id: 16,
      imageName: 'images/Mortal.png',
      title: 'Кухня',
      time: 'April 7, 2021',
      description:
          'Mortal Kombat” is an action-packed film based on the legendary video game series',
    ),
  ];

  final _searchController = TextEditingController();
  var _filteredMovies = <Movie>[];

  void _searchMovies() {
    final query = _searchController.text;
    if (query.isNotEmpty) {
      _filteredMovies = _movies.where((Movie movie) {
        return movie.title.toLowerCase().contains(query.toLowerCase());
      }).toList();
    } else {
      _filteredMovies = _movies;
    }

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    _filteredMovies = _movies;
    _searchController.addListener(_searchMovies);
  }

  void _onMovieTap(int index) {
    final id = _movies[index].id;
    Navigator.of(
      context,
    ).pushNamed('/main_screen/movie_details', arguments: id);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView.builder(
          padding: EdgeInsets.only(top: 70),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          itemCount: _filteredMovies.length,
          itemExtent: 163,
          itemBuilder: (BuildContext context, int index) {
            final _movie = _filteredMovies[index];
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Stack(
                children: [
                  Container(
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black.withOpacity(0.2)),
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Image(image: AssetImage(_movie.imageName)),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 20),
                              Text(
                                _movie.title,
                                style: TextStyle(fontWeight: FontWeight.bold),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 5),
                              Text(
                                _movie.time,
                                style: TextStyle(color: Colors.grey),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 20),
                              Text(
                                _movie.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 5),
                      ],
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      onTap: () {
                        _onMovieTap(index);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white.withAlpha(235),
              labelText: 'Поиск',
              border: OutlineInputBorder(),
            ),
          ),
        ),
      ],
    );
  }
}
