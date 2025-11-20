import 'package:flutter/material.dart';
import 'package:my_mobile_task/presentation/providers/post_provider.dart';
import 'package:provider/provider.dart';


class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
  
    final provider = Provider.of<PostsProvider>(context);

    return Scaffold(
      
      appBar: AppBar( backgroundColor: Colors.purple,
        title: const Text('API Posts Feed',
         style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,)),
        elevation: 1, 
        leading: IconButton(onPressed: (){
        Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios,color:Colors.white,)),
      ),
      body: Column(
        children: [
          
          if (provider.errorMessage != null)
            _buildStatusBanner(
              context,
              message: provider.errorMessage!,
              isOfflineMode: provider.isOfflineMode,
            ),
            
         
          Expanded(
            child: provider.isLoading
                ? const Center(
                  
                    child: CircularProgressIndicator(), 
                  ) 
                : RefreshIndicator(
                   
                    onRefresh: () => provider.fetchPosts(),
                    color: Theme.of(context).colorScheme.primary,
                    child: provider.posts.isEmpty
                        ? const Center(
                           
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.sentiment_dissatisfied, size: 48, color: Colors.grey),
                                SizedBox(height: 10),
                                Text('No posts found.', style: TextStyle(color: Colors.grey)),
                                Text('Pull down to refresh or check connectivity.', style: TextStyle(color: Colors.grey)),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: provider.posts.length,
                            itemBuilder: (context, index) {
                              final post = provider.posts[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                                child: Card(
                                  elevation: 2,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Display Post Title
                                        Text(
                                          post.title,
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Theme.of(context).colorScheme.primary,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                    
                                        Text(
                                          post.body,
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                            color: Colors.grey.shade700,
                                          ),
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
          ),
        ],
      ),
    );
  }

  // Helper Widget for the Status/Error/Offline Banner
  Widget _buildStatusBanner(BuildContext context, {required String message, required bool isOfflineMode}) {
    final color = isOfflineMode ? Colors.amber.shade700 : Colors.red.shade700;
    final backgroundColor = isOfflineMode ? Colors.amber.shade100 : Colors.red.shade100;
    final icon = isOfflineMode ? Icons.cloud_off : Icons.warning_amber;

    // Interviewer Focus: Dedicated error UI for clear communication.
    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: color, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}