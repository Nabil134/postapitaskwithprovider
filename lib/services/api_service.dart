import 'package:flutter/cupertino.dart';
import 'package:postapitask/data/network/base_api_service.dart';
import 'package:postapitask/data/network/network_api_service.dart';
import 'package:postapitask/utils/app_url.dart';

class ApiService{
  final BaseApiService _apiService =NetworkApiService();
  /*loginUser start here*/
Future<dynamic> loginUser(dynamic data) async {
  var response= await _apiService.getPostApiResponse(AppUrl.loginEndPoint, data);
  try{
    return response;
  }
  catch(e){
    debugPrint(e.toString());
  }

}
/*loginUser end here*/
/*getPosts start here*/
Future<List<dynamic>> getPosts() async {

  try{
    final response = await _apiService.getGetApiResponse(AppUrl.postEndPoint);
    if( response is List){
      return response;
    }
debugPrint("Unexpected response format:$response");
      return [];

  }
   catch(e){
    debugPrint(e.toString(),);
    return [];
   }

}
/*getPosts end here*/
/*addPosts start here*/
Future<Map<String,dynamic>?> addPosts(dynamic data) async {
  try{
    final response = await _apiService.getPostApiResponse(AppUrl.postEndPoint, data);
    if(response is Map<String,dynamic>){
      return response;
    }
    debugPrint("Unexpected Post Response: $response");
    return null;
  }
   catch(e){
    debugPrint("AddPost Error: $e");
    return null;

   }

}
/*addPosts end here*/
/*deletePost start here*/
Future<bool> deletePost(int id) async {
try{
   await _apiService.getDeleteApiResponse("${AppUrl.postEndPoint}/$id");
return true;
}
 catch(e){
   debugPrint("Delete Error: $e");
   return false;
 }
}
/*deletePost end here*/
/*updatePost start here*/
Future<dynamic> updatePost(int id,Map<String,dynamic> data) async {
  final response = await _apiService.getPutApiResponse("${AppUrl.postEndPoint}/$id", data);
  return response;

}
/*updatePost end here*/
}