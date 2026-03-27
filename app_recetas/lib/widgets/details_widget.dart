

import 'package:app_recetas/providers/provider_recipes.dart';
import 'package:app_recetas/widgets/tags_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DetailsWidget extends StatelessWidget{
  Map comida = {};
  DetailsWidget({super.key, required this.comida});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {
          Navigator.pushReplacementNamed(context, '/home');
        }, icon: Icon(Icons.arrow_back)),
        centerTitle: true,
        title: Text(comida['name']),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            FadeInImage(
              placeholder: AssetImage('assets/loading.png'), 
              image: NetworkImage(comida['image'])
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 50,
                  children: [
                    Row(
                      children: [
                      Icon(Icons.timer,color: Color.fromARGB(255, 236, 30, 15),),
                        Text('${comida['prepTimeMinutes']}')
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.star,color: Colors.amberAccent,),
                        Text('${comida['rating']}')
                      ],
                    ),
                    Row(
                      children: [
                        // Icon(Icons.signal_cellular_alt)
                        comida['difficulty']=='Easy'
                        ? Icon(Icons.signal_cellular_alt,color: Colors.green,)
                        : Icon(Icons.signal_cellular_alt_2_bar,color: Colors.yellow,),
                        Text('${comida['difficulty']}')
                      ],
                    ),
                      
                  ],
              ),
            ),
        
        
        
            Card(
              child: Row(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30),
                        child: Text('Ingredientes',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
                      )
                    ],
                  ),
                  SizedBox(width: 12,),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10,bottom: 10),
                      child: Column(
                        children: [
                          Text(((comida['ingredients'])as List).join('\n'))
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
        
            Card(
              child: Row(
                spacing: 50,
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30),
                        child: Text('Instrucciones',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
                      )
                    ],
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(((comida['instructions'])as List).join('\n'),textAlign: TextAlign.justify,),
                      ],
                    ),
                  ),
                  
                ],
              ),
            ),
            Card(
              child: Column(
                
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Tags',textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),)
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        
                        child: Wrap(
                          spacing: 80,
                          alignment: WrapAlignment.center,
                          children: comida['tags'].map<Widget>(
                            (tag)=>FloatingActionButton(
                                heroTag: '$tag',
                                onPressed: () {
                                  Provider.of<ProviderRecipes>(context,listen: false).tagsRecipes('$tag');
                                  Navigator.push(context, 
                                  MaterialPageRoute(builder: (context) => TagsWidget(tag: tag),));
                                }, 
                                backgroundColor: Color.fromARGB(255, 236, 30, 15),
                                child: Text('$tag',overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,),
                              ),
                        
                          ).toList()
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 15,
                  )
                ],
              ),
            ),
            Padding(padding: EdgeInsets.only(bottom: 20))
        
          ],
        ),
      ),
    );
  }
}