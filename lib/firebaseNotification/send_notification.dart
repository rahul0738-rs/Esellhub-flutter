import 'dart:convert';
import 'dart:developer';

import 'package:coll_proj/firebaseNotification/get_api_key.dart';
import 'package:http/http.dart' as http;

class SendNotification {
  static Future<void> sendNotificationUsingApi({
    required String? token,
    required String? title,
    required String? body,
    required Map<String,dynamic>? data,
  }) async{
    String serverApi=await GetServerKey().getServerKeyToken();
    log("notification server key:${serverApi}");
    String url="https://fcm.googleapis.com/v1/projects/esellhub-caecd/messages:send";

    var headers=<String,String>{
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $serverApi'
    };

    //message
    Map<String,dynamic> message={
      "message":{
          "token":token,
          "notification":{
            "body":body,
            "title":title
          },
          "data":data,
      }
    };

    // hit api
    final http.Response response=await http.post(
      Uri.parse(url),headers: headers,body: jsonEncode(message),
    );

    if(response.statusCode==200){
      log("notification send successfully");
    }else{
      log("notification not send");
    }
  }
}