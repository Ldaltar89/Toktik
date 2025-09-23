import 'package:toktik/Infrastructure/models/local_video_model.dart';
import 'package:toktik/domain/datasource/video_post_datasource_domain.dart';
import 'package:toktik/domain/entities/videos_post.dart';
import 'package:toktik/shared/data/local_video_post.dart';

class LocalVideoDatasourcesImpl implements VideoPostDatasourceDomain {
  @override
  Future<List<VideosPost>> getFavoriteVideosByUser(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<VideosPost>> getTrendingVideoByPage(int page) async {
    await Future.delayed(Duration(seconds: 2));

    final List<VideosPost> newVideos = videoPosts
        .map((video) => LocalVideoModel.fromJson(video).toVideosPostEntity())
        .toList();

    return newVideos;
  }
}
