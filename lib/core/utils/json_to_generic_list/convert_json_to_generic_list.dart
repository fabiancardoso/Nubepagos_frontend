

import 'dart:convert';

List<T> fromJsonList<T>(List<int> bodyBytes,T Function(Map<String,dynamic>) fromJson){
    List<T> list = [];
    var body = utf8.decode(bodyBytes);
    var json = jsonDecode(body);
    try{
      for(json in json){
      list.add(fromJson(json));
    } 
    }catch(e){
       list.add(fromJson(json));
    }
    return list;
} 