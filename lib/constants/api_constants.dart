class ApiConstants {
  // baseUrl
  static const baseUrl = "https://jsonplaceholder.typicode.com";
  // Apies endpoint
  static const String posts = '/posts';
  static const String singlePost = '/posts/1';
  static const String comments = '/comments';
  static const String postComments = '/posts/1/comments';
  static const String albums = '/albums';
  static const String photos = '/photos';
  static const String todos = '/todos';
  static const String singleTodo = '/todos/1';
  static const String users = '/users';
  static const String singleUser = '/users/1';
  static const String userPosts = '/users/1/posts';
  static const String userAlbums = '/users/1/albums';
  static const String userTodos = '/users/1/todos';
  static const String userComments = '/comments?postId=1';
  static const String limitedPosts = '/posts?_limit=5';
}
