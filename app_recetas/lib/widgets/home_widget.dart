
import 'package:app_recetas/providers/provider_recipes.dart';
import 'package:app_recetas/widgets/details_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeWidget extends StatelessWidget{
  const HomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    String page = '1';
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text('App recetas'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/search');
            }, 
            icon: Icon(Icons.search)
          )
        ],
      ),
      body: Consumer<ProviderRecipes>(builder: (context, value, child) {
        final data =  value.recipesAll;
        final recetas = data['recipes'] ?? [];
        return 
        Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) { 
                // ListTile(
                //   title: Text('$recetas[index]["name"]'),
                // ),
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text('${recetas[index]['name']}',
                                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),),
                                  )
                                ],
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, 
                                  MaterialPageRoute(builder: (context) => DetailsWidget(comida: recetas[index]),));
                                },
                                child: FadeInImage(placeholder: AssetImage('assets/loading.png'), 
                                  image: NetworkImage(recetas[index]['image'])
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: 75,
                                children: [
                                  // Text('Dificultad: ${recetas[index]['difficulty']}'),
                                  Row(
                                    children: [
                                      Text('Dificultad: ',style: TextStyle(fontWeight: FontWeight.bold),),
                                      Text('${recetas[index]['difficulty']}')
                                    ],
                                  ),
                                  // Text('Tiempo de preparación: ${recetas[index]["prepTimeMinutes"]} min'),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Text('Tiempo de preparación: ',style: TextStyle(fontWeight: FontWeight.bold),),
                                        Text('${recetas[index]['prepTimeMinutes']}')
                                      ],
                                    ),
                                  )
                                ],


                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 0),
                                child: Row(
                                  children: [
                                    // Text('Tipo de cocina: ${recetas[index]["cuisine"]}'),
                                    Text('Tipo de cocina: ',style: TextStyle(fontWeight: FontWeight.bold),),
                                    Text('${recetas[index]['cuisine']}')
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  // Text('Calificación: ${recetas[index]['rating']}'),
                                  Text('Calificación: ',style: TextStyle(fontWeight: FontWeight.bold),),
                                  Text('${recetas[index]['rating']}'),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  recetas[index]['rating']>4.5
                                  ? 
                                    Row(
                                      children: [
                                        Icon(Icons.star,color: Colors.amberAccent,),
                                        Icon(Icons.star,color: Colors.amberAccent,),
                                        Icon(Icons.star,color: Colors.amberAccent,),
                                        Icon(Icons.star,color: Colors.amberAccent,),
                                        Icon(Icons.star_half_outlined,color: Colors.amberAccent,)
                                      ],
                                    )
                                  : Row(
                                    children: [
                                      Icon(Icons.star,color: Colors.amberAccent,),
                                      Icon(Icons.star,color: Colors.amberAccent,),
                                      Icon(Icons.star,color: Colors.amberAccent,),
                                      Icon(Icons.star,color: Colors.amberAccent,),
                                    ],
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  // Text('Tag principal: ${((recetas[index]['tags'])as List).join(', ')}'),
                                  Text('Tag principal: ',style: TextStyle(fontWeight: FontWeight.bold,),),
                                  Expanded(child: Text(((recetas[index]['tags'])as List).join(', ')))
                                ],
                              ),
                              Padding(padding: EdgeInsets.only(bottom: 0))
                              
                            ],
                          ),
                        
                          // Column(
                          //   children: [
                          //     FadeInImage(placeholder: AssetImage('assets/loading.png'), 
                          //       image: NetworkImage(recetas[index]['image'])
                          //     ),
                          //     Text('Dificultad: ${recetas[index]['difficulty']}'),
                          //     Text('Tiempo de preparación ${recetas[index]["prepTimeMinutes"]} min'),
                          //   ],
                          // )
                        ),
                      ),
                
                
                
                    ],
                  );
                },
                itemCount: recetas.length,
                ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                ElevatedButton(onPressed: () {
                  Provider.of<ProviderRecipes>(context,listen: false).getRecipes('0');
                },style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 236, 30, 15)
                ),
                child: Text('1',style: TextStyle(color: Colors.white),),
                ),

                ElevatedButton(onPressed: () {
                  Provider.of<ProviderRecipes>(context,listen: false).getRecipes('10');
                  page='2';
                },style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 236, 30, 15)
                ),
                child: Text('2',style: TextStyle(color: Colors.white)),),

                ElevatedButton(onPressed: () {
                  Provider.of<ProviderRecipes>(context,listen: false).getRecipes('20');
                  page ='3';
                },style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 236, 30, 15)
                ),
                child: Text('3',style: TextStyle(color: Colors.white)),),

                ElevatedButton(onPressed: () {
                  Provider.of<ProviderRecipes>(context,listen: false).getRecipes('30');
                  page = '4';
                },style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 236, 30, 15)
                ),
                child: Text('4',style: TextStyle(color: Colors.white)),),

                ElevatedButton(onPressed: () {
                  Provider.of<ProviderRecipes>(context,listen: false).getRecipes('40');
                  page = '5';
                },style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 236, 30, 15)
                ),
                child: Text('5',style: TextStyle(color: Colors.white)),)
              ],
            ),
            Padding(padding: EdgeInsets.only(bottom: 10))
          ],
        );
      },),
    );
  }
}