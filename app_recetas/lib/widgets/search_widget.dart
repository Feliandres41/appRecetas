

import 'package:app_recetas/providers/provider_recipes.dart';
import 'package:app_recetas/widgets/details_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchWidget extends StatelessWidget{
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    String orden = 'Desc';
    bool estado = false;
    final _buscar = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Expanded(child: 
            Form(child: 
            TextFormField(
              controller: _buscar,
              decoration: InputDecoration(
                labelText: 'Buscar'
              ),
            ))),
            ElevatedButton(
              onPressed: () {

                  Provider.of<ProviderRecipes>(context,listen: false).searchRecipes(_buscar.text,'');

              
              }, 
              child: Icon(Icons.search)
            )
          ],
        ),
      ),
      body: Consumer<ProviderRecipes>(builder: (context, value, child) {
        final data = value.searchAll;
        final resultado = data['recipes'] ?? [];
        return 
        // Text('$resultado');
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Resultados encontrados: ${resultado.length}'),
                TextButton(
                  onPressed: () {
                    if(estado==false){
                      Provider.of<ProviderRecipes>(context,listen: false).searchRecipes(_buscar.text, 'desc');
                      estado=true;
                      orden='asc';
                    }else{
                      Provider.of<ProviderRecipes>(context,listen: false).searchRecipes(_buscar.text, 'asc');
                      estado=false;
                      orden='desc';
                    }
                  }, 
                  child: Text(orden)
                )
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  final resul = resultado[index];
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsWidget(comida: resul),));
                        },
                        child: Card(
                          child: Column(
                            children: [
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(resul['name']),
                                    ),
                                  ],
                                ),
                              FadeInImage(
                                placeholder: AssetImage('assets/loading.png'), 
                                image: NetworkImage(resul['image']),
                                width: double.infinity,
                                height: 200,
                                fit: BoxFit.cover,
                                
                              ),
                        
                            ],
                          ),
                        ),
                      ),
                      Padding(padding: EdgeInsets.only(bottom: 20))
                    ],
                  );
                },
                itemCount: resultado.length,
              ),
            ),
          ],
        );

      },),
    );
  }
}