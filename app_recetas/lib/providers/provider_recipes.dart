

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ProviderRecipes extends ChangeNotifier{
  ProviderRecipes(){
    getRecipes(_buscar);
    searchRecipes(_buscar,'asc');
    tagsRecipes(_buscar);
  }
  final String _buscar = '';
  Map recipesAll = {};
  Map searchAll = {};
  Map tagsAll = {};
  Future<void> getRecipes (String? skip)async{
    final linkRecipes = 'https://dummyjson.com/recipes?limit=10&skip=$skip';
    final parse = Uri.parse(linkRecipes);
    final respuesta = await http.get(parse);
    if(respuesta.statusCode==200){
      print('Api conectada');
      recipesAll = jsonDecode(respuesta.body);
      notifyListeners();
    }else{
      print('Error con la api');
    }
  }
  Future<void> searchRecipes (String buscar, String alf)async{
    final linkRecipes = 'https://dummyjson.com/recipes/search?q=$buscar&sortBy=name&order=$alf';
    final parse = Uri.parse(linkRecipes);
    final respuesta = await http.get(parse);
    if(respuesta.statusCode==200){
      print('Api conectada busqueda');
      searchAll = jsonDecode(respuesta.body);
      notifyListeners();
    }else{
      print('Error con la api busqueda');
    }
  }
  Future<void> tagsRecipes (String tag)async{
    final linkRecipes = 'https://dummyjson.com/recipes/tag/$tag';
    final parse = Uri.parse(linkRecipes);
    final respuesta = await http.get(parse);
    if(respuesta.statusCode==200){
      print('Api conectada Tags');
      tagsAll = jsonDecode(respuesta.body);
      notifyListeners();
    }else{
      print('Error con la api tags');
    }
  }
}