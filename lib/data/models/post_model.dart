class PostModel {
  final int userID;
  final int id;
  final String title;
  final String body;


PostModel({required this.id,required this.userID, required this.body, required this.title});

 factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      userID: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'], 
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'userId': userID,
      'id': id,
      'title': title,
      'body': body,
    };
  }
}