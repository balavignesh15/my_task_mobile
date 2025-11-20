import 'dart:convert';

import 'package:my_mobile_task/data/models/post_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheService {
 static const String _postkey= 'Cached_posts' ;

 Future<void>savePost(List<PostModel>posts)async {

  final prefs = await SharedPreferences.getInstance();
   final jsonString = jsonEncode(posts.map((p) => p.toJson()).toList());
    await prefs.setString(_postkey, jsonString);

 }
  Future<List<PostModel>> loadPosts() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_postkey);   
    
    if (jsonString == null) {
      return [];
    }

    // Convert JSON string back to List<PostModel>
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((json) => PostModel.fromJson(json)).toList();
  }

}