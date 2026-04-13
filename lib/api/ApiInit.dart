import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiInit {

  var serverUrl = 'https://randomuser.me/';

  postRequest( data , String funcUrl ) async {

    var url = serverUrl + funcUrl;

    var postRequest = await http.post(

      Uri.parse(url),

      body: jsonEncode(data),

    );

  }

  getRequest( String funcUrl ) async {

    var url = serverUrl + funcUrl;

    var requestGet = await http.get(Uri.parse(url));

    if(requestGet.statusCode == 200){

      var requestResult = jsonDecode(requestGet.body);

      return requestResult;

    }

  }


  headerRequest(){

    return {

      'application/json' : 'application/json',

    };

  }
  
}