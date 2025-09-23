import 'package:toktik/domain/datasource/video_post_datasource_domain.dart';
import 'package:toktik/domain/entities/videos_post.dart';
import 'package:toktik/domain/repositories/video_post_repository_domain.dart';

class VideosPostRepositoryImpl implements VideoPostRepositoryDomain {
  final VideoPostDatasourceDomain videoPostDatasourceDomain;

  VideosPostRepositoryImpl({required this.videoPostDatasourceDomain});

  @override
  Future<List<VideosPost>> getFavoriteVideosByUser(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<VideosPost>> getTrendingVideoByPage(int page) {
    return videoPostDatasourceDomain.getTrendingVideoByPage(page);
  }
}
