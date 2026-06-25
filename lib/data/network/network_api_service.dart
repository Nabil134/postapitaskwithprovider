import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:postapitask/data/app_exceptions.dart';
import 'package:postapitask/data/network/base_api_service.dart';
import 'package:http/http.dart'as http;

class NetworkApiService extends BaseApiService{
  @override
  Future<dynamic> getGetApiResponse(String url) async {
    dynamic responseJson;
    try{
      final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 3),);
      responseJson = _returnResponse(response);
    }
    on SocketException{
      throw FetchDataException("No Internet Connection");
    }
    on TimeoutException{
      throw FetchDataException("Request Timeout");
    }
    return responseJson;
  }

  @override
  Future<dynamic> getPostApiResponse(String url, data) async {
    dynamic responseJson;
    try{
      final response = await http.post(Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
        body:jsonEncode(data),).timeout(Duration(seconds: 3),);
      responseJson = _returnResponse(response);
    }
      on SocketException{
      throw FetchDataException("No Internet Connection");
      }
      on TimeoutException{
      throw FetchDataException("Request Timeout");
      }
      return responseJson;
  }
  @override
  Future<dynamic> getDeleteApiResponse(String url) async {
    dynamic responseJson;
    try{
final  response= await http.delete(Uri.parse(url)).timeout(Duration(seconds: 10),);
responseJson = response;
    }
    on SocketException{
      throw FetchDataException("No Internet Connection");
    }
    on TimeoutException{
      throw FetchDataException("Request Timeout");
    }
    return responseJson;
  }
  @override
  Future<dynamic> getPutApiResponse(String url, data) async {
    dynamic responseJson;
    try{
      final response= await http.put(Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json',
        },
        body: jsonEncode(data),
      ).timeout(const Duration(seconds: 10),);
      responseJson = _returnResponse(response);
    }
    on SocketException{
      throw FetchDataException("No Internet Connection");
    }
    on TimeoutException{
      throw FetchDataException("Request Timeout");
    }
        return responseJson;
  }
/*returnResponse start here*/
dynamic _returnResponse(http.Response response){
  switch(response.statusCode){
    case 200:
      return response.body.isNotEmpty?jsonDecode(response.body):null;
    case 201:
      return response.body.isNotEmpty ? jsonDecode(response.body) : null;
    case 400:
      throw BadDataException(response.body.toString());
    case 401:
    case 403:
      throw UnAuthorizedException(response.body.toString());
    case 404:
      throw NotFoundException(response.body.toString());
    case 500:
      throw FetchDataException("Internal Server Error");
    case 502:
      throw FetchDataException("Bad Gateway");
    case 503:
      throw FetchDataException("Service Unavailable");
    default:
      throw FetchDataException("Error occurred with status code:${response.statusCode}");
  }
}
/*returnResponse end here*/
}