enum ApiResponseType {
  postList,
  post,
  commentList,
  albumList,
  photoList,
  todoList,
  todo,
  userList,
  user,
}

class ApiItem {
  final String title;
  final String endpoint;
  final ApiResponseType responseType;

  ApiItem({
    required this.title,
    required this.endpoint,
    required this.responseType,
  });
}
