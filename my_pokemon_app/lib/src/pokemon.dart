import 'package:flutter/material.dart';

class Pokemon extends StatelessWidget {
  Pokemon({super.key});

  final List<String> listPokemon = [
    "Bullbasaur",
    "Charmander",
    "Eevee",
    "Pidgey",
    "Pikachu",
    "Pokeball",
    "Rattata",
    "Snorlax",
    "Squirtle",
    "Zubat",
  ];

  @override
  Widget build(BuildContext context) {
    print("_print pokemen ${listPokemon[1]}");
    listPokemon.forEach((element) {
      if (element == "Pikachu") {
        print("_print pika pika");
      } else {
        print("_print $element");
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("My Pokemon App")),
      body: Container(child: Image.asset("images/bullbasaur.png")),
      // body: ListView.builder(
      //   itemCount: listPokemon.length,
      //   itemBuilder: (context, index) {
      //     return Container(
      //       padding: EdgeInsets.all(20),
      //       child: Text(
      //         listPokemon[index],
      //         style: TextStyle(fontSize: 20),
      //       ),
      //     );
      //   },
      // ),
    );
  }
}
