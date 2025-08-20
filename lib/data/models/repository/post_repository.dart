import 'package:dio/dio.dart';
import 'package:flutter_blog/_core/utils/my_http.dart';
import 'package:logger/logger.dart';
import 'package:flutter/material.dart';

import '../post.dart';
import '../user.dart';

class PostRepository {
  // 글 작성 요청
  Future<Map<String, dynamic>> write(
      String title, String content, String accessToken) async {
    Response response =
        await dio.post("/api/post", data: {"title": title, "content": content});
    final responseBody = response.data;
    Logger().d(responseBody);
    return responseBody;
  }

  // 목록 조회 (페이지 네이션 처리)
  Future<Map<String, dynamic>> getList({int page = 0}) async {
    Response response =
        await dio.get("/api/post", queryParameters: {"page": page});
    final responseBody = response.data;
    Logger().d(responseBody);
    return responseBody;
  }

  // 조회 - 단일 조회
  Future<Map<String, dynamic>> getOne(int postId) async {
    Response response = await dio.get("/api/post/${postId}");
    final responseBody = response.data;
    Logger().d(responseBody);
    return responseBody;
  }

  // 삭제
  Future<Map<String, dynamic>> deleteOne(int postId) async {
    Response response = await dio.delete("/api/post/${postId}");
    final responseBody = response.data;
    Logger().d(responseBody);
    return responseBody;
  }

  // 수정
  Future<Map<String, dynamic>> updateOne(Post post) async {
    Response response = await dio.put("/api/post/${post.id}", data: {
      "title": post.title,
      "content": post.content,
    });

    final responseBody = response.data;
    Logger().d(responseBody);
    return responseBody;
  }
}

void main() {
  final _accessToken =
      "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzUxMiJ9.eyJpbWdVcmwiOiIvaW1hZ2VzLzEucG5nIiwic3ViIjoibWV0YWNvZGluZyIsImlkIjo0LCJleHAiOjE3NTU4MjM4MTUsInVzZXJuYW1lIjoicXdlciJ9.3RNqBWsqaayHDnxNDLZKDviTtCv-EwdpbFp6wLCRZiZaW1PwV_ppiDqYhj1ISzG1VEo0NKoVauYvEz8JXvmRaQ";
  dio.options.headers['Authorization'] = 'Bearer $_accessToken';
  Post post = Post(
    id: 1,
    title: "updated title",
    content: "updated content",
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    bookmarkCount: 1,
    user: User(),
  );
  PostRepository().updateOne(post);
}
