import 'package:flutter/material.dart';
import './database/joke.dart';
Color appColor = Colors.green[300] as Color;

List<JokeData> jokes = [joke1, joke2, joke3, joke4, joke5, joke1, joke2, joke3, joke4, joke5, joke1, joke2, joke3, joke4, joke5,joke1, joke2, joke3, joke4, joke5];

void main() => runApp(MaterialApp(
      
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          title: const Text("Favorite Jokes"),
        ),
        body: ListView(
          children: [
          ...jokes.map(
            (joke){
              return FavoriteCard(
                joke: joke,
              );
            }
          ),
          ],
          
        ),
      ),
    ));

class FavoriteCard extends StatefulWidget {

final JokeData joke;
  const FavoriteCard({
    super.key,
    required this.joke
  });

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
  bool _isFavorite = false;


  void onFavoriteClick() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }
 
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
           Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.joke.title,
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10.0),
                Text(widget.joke.description)
              ],
            ),
          ),
          IconButton(
              onPressed: onFavoriteClick,
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : Colors.grey,
              ))
        ],
      ),
    );
  }
}
