import 'package:flutter_blog/data/models/user.dart';

class Post {
  int id;
  String title;
  String content;
  DateTime createdAt;
  DateTime updatedAt;
  User user;
  int bookmarkCount;

  // 현재 사용자의 북마크 여부 (로그인 상태에 따라 달라짐)
  bool? isBookmark;

  // post.createdAt.year - 2025
  // DateTime.now().difference(post.createdAt);

  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt, // 생성 일시
    required this.updatedAt, // 수정 일시
    required this.user, // 작성자(관계형 데이터)
    required this.bookmarkCount,
    this.isBookmark,
  });

  // 문자열을 DateTime 형변환 처리해 주어야 한다.
  Post.fromMap(Map<String, dynamic> data)
      : id = data['id'],
        title = data['title'],
        content = data['content'],
        createdAt = DateTime.parse(data['createdAt']),
        updatedAt = DateTime.parse(data['updatedAt']),
        isBookmark = data['isBookmark'],
        user = User.fromMap(data['user']),
        bookmarkCount = data['bookmarkCount'];

  @override
  String toString() {
    return 'Post{id: $id, title: $title, content: $content, createdAt: $createdAt, updatedAt: $updatedAt, user: $user, bookmarkCount: $bookmarkCount, isBookmark: $isBookmark}';
  }
}
