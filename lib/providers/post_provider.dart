import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:postapitask/services/api_service.dart';
import 'package:postapitask/utils/utils.dart';

import '../models/post_model.dart';

class PostProvider with ChangeNotifier{
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


ApiService apiService =ApiService();
List<PostModel> _posts=[];
List<PostModel> get posts=>_posts;
bool _isLoading=false;
bool get isLoading=>_isLoading;
/*setLoading start here*/
void setLoading(bool value){
  _isLoading=value;
  notifyListeners();
}
/*setLoading end here*/
/*fetchPosts start here*/
Future<void> fetchPosts(BuildContext context) async {
setLoading(true);
try{
  final response =await  apiService.getPosts();
  _posts = response.map<PostModel>((e) => PostModel.fromJson(e)).toList();
}
    catch(e){
  debugPrint(e.toString(),);
  Utils.flushBarErrorMessage("Failed To Fetch Posts", context);
    }
    finally{
  setLoading(false);
    }
}
/*fetchPosts end here*/
/*refreshPosts start here*/
  Future<void> refreshPosts(BuildContext context) async {
    setLoading(true);
    try{
      final response =await  apiService.getPosts();
      _posts = response.map<PostModel>((e) => PostModel.fromJson(e)).toList();
    }
    catch(e){
      debugPrint(e.toString(),);
      _posts=[];
    }
    finally{
      setLoading(false);
    }
  }
/*refreshPosts end here*/
/*addPosts start here*/
Future<bool> addPost(Map<String,dynamic> data) async {
  final response= await apiService.addPosts(data);
  if(response!=null){
    final post = PostModel.fromJson(response);
    _posts.insert(0, post);
    notifyListeners();
    return true;
  }
return false;
}
/*addPosts end here*/
/*deletePost start here*/
Future<bool> deletePost(int id) async {
  try{
final success =await apiService.deletePost(id);
if(success){
  _posts.removeWhere((post) => post.id==id);
  notifyListeners();
  return true;
}
return false;
  }
  catch(e){
    debugPrint(e.toString());
    return false;
  }

}
/*deletePost end here*/
/*updatePost start here*/
Future<bool> updatePost(int id,Map<String,dynamic> data) async {
  try{
    final response = await apiService.updatePost(id, data);
    if(response!=null){
      final updatedPost= PostModel.fromJson(response);
      print(updatedPost);
      int index= _posts.indexWhere((post) => post.id==id);
      if(index!=-1){
_posts[index] = updatedPost;
notifyListeners();
      }
      return true;
    }
    return false;
  }
      catch(e){
    debugPrint("Updated Post Error: ${e.toString()}");
    return false;
      }

}
/*updatePost end here*/

}