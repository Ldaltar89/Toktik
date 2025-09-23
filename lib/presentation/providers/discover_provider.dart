import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/videos_post.dart';
import 'package:toktik/domain/repositories/video_post_repository_domain.dart';

class DiscoverProvider extends ChangeNotifier {
  final VideoPostRepositoryDomain videoPostRepositoryDomain;

  bool initialLoading = true;
  List<VideosPost> videos = [];

  DiscoverProvider({required this.videoPostRepositoryDomain});

  Future<void> loadNextPage() async {
    // final List<VideosPost> newVideos = videoPosts
    //     .map((video) => LocalVideoModel.fromJson(video).toVideosPostEntity())
    //     .toList();
    final newVideos = await videoPostRepositoryDomain.getTrendingVideoByPage(1);

    videos.addAll(newVideos);
    initialLoading = false;

    notifyListeners();
  }
}
