import 'package:api_integration/constants/api_constants.dart';
import 'api_item.dart';

final List<ApiItem> apiItems = [
  ApiItem(
    title: 'Posts',
    endpoint: ApiConstants.posts,
    responseType: ApiResponseType.postList,
  ),
  ApiItem(
    title: 'Single Post',
    endpoint: ApiConstants.singlePost,
    responseType: ApiResponseType.post,
  ),
  ApiItem(
    title: 'Comments',
    endpoint: ApiConstants.comments,
    responseType: ApiResponseType.commentList,
  ),
  ApiItem(
    title: 'Post Comments',
    endpoint: ApiConstants.postComments,
    responseType: ApiResponseType.commentList,
  ),
  ApiItem(
    title: 'Albums',
    endpoint: ApiConstants.albums,
    responseType: ApiResponseType.albumList,
  ),
  ApiItem(
    title: 'Photos',
    endpoint: ApiConstants.photos,
    responseType: ApiResponseType.photoList,
  ),
  ApiItem(
    title: 'Todos',
    endpoint: ApiConstants.todos,
    responseType: ApiResponseType.todoList,
  ),
  ApiItem(
    title: 'Single Todo',
    endpoint: ApiConstants.singleTodo,
    responseType: ApiResponseType.todo,
  ),
  ApiItem(
    title: 'Users',
    endpoint: ApiConstants.users,
    responseType: ApiResponseType.userList,
  ),
  ApiItem(
    title: 'Single User',
    endpoint: ApiConstants.singleUser,
    responseType: ApiResponseType.user,
  ),
  ApiItem(
    title: 'User Posts',
    endpoint: ApiConstants.userPosts,
    responseType: ApiResponseType.postList,
  ),
  ApiItem(
    title: 'User Albums',
    endpoint: ApiConstants.userAlbums,
    responseType: ApiResponseType.albumList,
  ),
  ApiItem(
    title: 'User Todos',
    endpoint: ApiConstants.userTodos,
    responseType: ApiResponseType.todoList,
  ),
  ApiItem(
    title: 'User Comments',
    endpoint: ApiConstants.userComments,
    responseType: ApiResponseType.commentList,
  ),
  ApiItem(
    title: 'Limited Posts',
    endpoint: ApiConstants.limitedPosts,
    responseType: ApiResponseType.postList,
  ),
];
