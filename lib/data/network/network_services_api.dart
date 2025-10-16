import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:al_kabab/data/app_exceptions.dart';
import 'package:al_kabab/data/network/base_services_api.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class NetworkServicesApi extends BaseApiServices{
  dynamic responseJson;
  @override
  Future getApiResponse(String url) async{
   try{
  final response= await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
  responseJson=returnResponse(response);

   }on SocketException{
     throw FetchDataException('No Internet Connection');
   }
  }

  @override
  Future getPostApiResponse(String url , dynamic data) async{


    if (kDebugMode) {
      print(url);
      print(data);
    }

    dynamic responseJson ;
    try {

      http.Response response = await http.post(
          Uri.parse(url),
          body: data
      ).timeout( const Duration(seconds: 10));

      responseJson = returnResponse(response);
    }on SocketException {
      throw NoInternetException('No Internet Connection');
    }on TimeoutException {
      throw FetchDataException('Network Request time out');
    }

    if (kDebugMode) {
      print(responseJson);
    }
    return responseJson ;
  }
  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson ;
      case 400:
        throw BadRequestException(response.body.toString());
      case 500:
      case 404:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException('Error occurred while communicating with server');
    }

  }
  
}