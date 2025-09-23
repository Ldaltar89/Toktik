import 'package:toktik/domain/entities/videos_post.dart';

abstract class VideoPostDatasourceDomain {
  Future<List<VideosPost>> getTrendingVideoByPage(int page);
  Future<List<VideosPost>> getFavoriteVideosByUser(String userId);
}
