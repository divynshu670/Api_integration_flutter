import 'package:api_integration/models/album.dart';
import 'package:api_integration/models/comment.dart';
import 'package:api_integration/models/photo.dart';
import 'package:api_integration/models/post.dart';
import 'package:api_integration/models/todo.dart';
import 'package:api_integration/models/user.dart';

import 'api_item.dart';

dynamic mapResponse(ApiResponseType type, dynamic json) {
  switch (type) {
    case ApiResponseType.postList:
      return (json as List).map((e) => Post.fromJson(e)).toList();

    case ApiResponseType.post:
      return Post.fromJson(json);

    case ApiResponseType.commentList:
      return (json as List).map((e) => Comment.fromJson(e)).toList();

    case ApiResponseType.albumList:
      return (json as List).map((e) => Album.fromJson(e)).toList();

    case ApiResponseType.photoList:
      return (json as List).map((e) => Photo.fromJson(e)).toList();

    case ApiResponseType.todoList:
      return (json as List).map((e) => Todo.fromJson(e)).toList();

    case ApiResponseType.todo:
      return Todo.fromJson(json);

    case ApiResponseType.userList:
      return (json as List).map((e) => User.fromJson(e)).toList();

    case ApiResponseType.user:
      return User.fromJson(json);
  }
}
