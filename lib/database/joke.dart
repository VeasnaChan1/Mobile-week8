import 'package:flutter/material.dart';

class JokeData {
  final IconData icon;
  final String title;
  final String description;

  JokeData({required this.icon, required this.title, required this.description});
}

JokeData joke1 = JokeData(icon: Icons.favorite, title: "Dad's Joke", description: "Jokes those are made by dad, too brutal");
JokeData joke2 = JokeData(icon: Icons.favorite, title: "Dad's Joke", description: "Jokes those are made by dad, too brutal");
JokeData joke3 = JokeData(icon: Icons.favorite, title: "Dad's Joke", description: "Jokes those are made by dad, too brutal");
JokeData joke4 = JokeData(icon: Icons.favorite, title: "Dad's Joke", description: "Jokes those are made by dad, too brutal");
JokeData joke5 = JokeData(icon: Icons.favorite, title: "Dad's Joke", description: "Jokes those are made by dad, too brutal");

final List<JokeData> jokes = [
  joke1, joke2, joke3, joke4, joke5,
  joke1, joke2, joke3, joke4, joke5,
  joke1, joke2, joke3, joke4, joke5,
  joke1, joke2, joke3, joke4, joke5,
];

