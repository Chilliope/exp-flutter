import 'package:flutter/material.dart';

class Pokemon extends StatelessWidget {
  Pokemon({super.key});

  final List<String> listPokemon = [
    "Bullbasaur",
    "Charmender",
    "Eevee",
    "Pidgey",
    "Pikachu",
    "Pokeball",
    "Rattata",
    "Snorlax",
    "Squirtle",
    "Zubat"
  ];

  @override
  Widget build(BuildContext context) {

    // print("print pokemon ${listPokemon[1]}");
    listPokemon.forEach((element) {
      if(element == "Pikachu") {
        print("pika pika pika");
      } else {
        print("print $element");
      }
    },);

    return Scaffold(
      appBar: AppBar(
        title: Text("My Pokemon App"),
      ),
      // body: Container(
      //   child: Image.asset("images/zubat.png"),
      // ),
      body: ListView.builder(
        itemCount: listPokemon.length,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.all(20),
            child: Text(
              listPokemon[index],
              style: TextStyle(
                fontSize: 20
              ),
            ),
          );
        },
      )
    );
  }
}