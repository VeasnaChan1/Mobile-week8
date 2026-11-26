import 'package:flutter/material.dart';
import '../database/joke.dart';
import './favoritecard.dart';
class JokesPage extends StatefulWidget {
  const JokesPage({super.key});

  @override
  State<JokesPage> createState() => _JokesPageState();
}

class _JokesPageState extends State<JokesPage> {
  // Stores the index of the single favorite joke (null if none selected)
  int? _favoriteIndex;

  void _handleFavoriteToggle(int index) {
    setState(() {
      if (_favoriteIndex == index) {
        _favoriteIndex = null; // unselect if already selected once
      } else {
        _favoriteIndex = index; // Set this joke as the sole favorite
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("Favorite Jokes"),
      ),
      body: ListView.builder(
        itemCount: jokes.length,
        itemBuilder: (context, index) {
          return FavoriteCard(
            joke: jokes[index],
            isFavorite: _favoriteIndex == index,
            onFavoriteClick: () => _handleFavoriteToggle(index),
          );
        },
      ),
    );
  }
}