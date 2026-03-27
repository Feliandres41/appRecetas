

import 'package:app_recetas/providers/provider_recipes.dart';
import 'package:app_recetas/widgets/details_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TagsWidget extends StatelessWidget{
  String tag = '';
  TagsWidget({super.key, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(tag),
      ),
      body: Consumer<ProviderRecipes>(builder: (context, value, child) {
        final data = value.tagsAll;
        final tags = data['recipes'] ?? [];
        return ListView.builder(
          itemBuilder: (context, index) => 
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Card(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('${tags[index]['name']}')
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => DetailsWidget(comida: tags[index]),));
                    },
                    child: FadeInImage(
                      placeholder: AssetImage('assets/loading.png'), 
                      image: NetworkImage(tags[index]['image']),
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 80,
                    children: [
                      Row(
                        children: [
                          Text('Dificultad: ',style: TextStyle(fontWeight: FontWeight.bold),),
                          Text('${tags[index]['difficulty']}'),
                        ],
                      ),
                      Row(
                        children: [
                          Text('Tiempo de preparación: ',style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('${tags[index]['prepTimeMinutes']}')
                        ],
                      )
                    ],
                  )

                ],
              ),
            ),
          ),
          itemCount: tags.length,
        );
      },),
    );
  }
}