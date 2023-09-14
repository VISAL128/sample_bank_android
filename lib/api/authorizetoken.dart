import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AuthorizeToken{

  static Future<Auth> authorizeToken() async{
      final url=Uri.parse("http://dc.oone.bz:40011/security/authorize");
      final header=<String,String>{
        'Content-Type':'application/json'
      };
      final body=<String,dynamic>{      
          "email": "bank6@gmail.com",
          "password": "bank6",
          "clientId": "bank_client",
          "secret": "Wuq98rPLwYfvDJ2e",
          "refreshToken": ""
      };

      try{
        var response=await http.post(url,headers: header,body: jsonEncode(body));
        var result=response.body;

        debugPrint("============>$result");

        return Auth.fromJson(jsonDecode(result));

      }catch(e){
        throw Exception(e);
      }

  }
}


class Auth{
  String issuer;
  String token;
  Auth({required this.issuer,required this.token});

  factory Auth.fromJson(Map<String,dynamic> json){
    return Auth(issuer: json['issuer'], token: json['token']);
  }
}