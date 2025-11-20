import 'package:flutter/material.dart';
import 'package:my_mobile_task/services/connectivity_service.dart';
import '../../data/local/cache_service.dart';
import '../../data/models/post_model.dart';
import '../../data/network/api_service.dart';


class PostsProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final CacheService _cacheService = CacheService();
  final ConnectivityService _connectivityService = ConnectivityService();

  List<PostModel> _posts = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isOfflineMode = false;

  List<PostModel> get posts => _posts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isOfflineMode => _isOfflineMode;

  PostsProvider() {
    fetchPosts(showLoading: true);
  }

  Future<void> fetchPosts({bool showLoading = false}) async {
    if (showLoading) {
      _isLoading = true;
      notifyListeners();
    }
    
    _errorMessage = null;
    _isOfflineMode = false;
    final isConnected = await _connectivityService.isConnected();

    if (isConnected) {
   
      try {
        _posts = await _apiService.fetchPosts();
        
        await _cacheService.savePost(_posts); 
      } catch (e) {
    
        _posts = await _cacheService.loadPosts(); // Load cache as fallback
        if (_posts.isNotEmpty) {
           _isOfflineMode = true;
           _errorMessage = "API failed. Showing cached data.";
        } else {
           _errorMessage = "Connection error. Please try again.";
        }
      }
    } else {
      // 4. OFFLINE MODE 
      _posts = await _cacheService.loadPosts();
      _isOfflineMode = true;
      if (_posts.isEmpty) {
        _errorMessage = "You are completely offline. No cached data found.";
      } else {
        
        _errorMessage = "You are offline. Showing cached data.";
      }
    }

    _isLoading = false;
    notifyListeners();
  }
}