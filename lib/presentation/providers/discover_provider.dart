import 'package:flutter/material.dart';
import 'package:toktik_app/domain/entities/video_post_entity.dart';
import 'package:toktik_app/shared/data/local_video_posts.dart';
import '../../infrastructure/models/local_video_model.dart';

class DiscoverProvider extends ChangeNotifier {
  //TODO : Repository, Data Source

  bool initialLoading = true;
  List<VideoPostEntity> videos = [];

  Future<void> loadNextPage() async {
    // await Future.delayed(const Duration(seconds: 2));

    final List<VideoPostEntity> newVideos = videoPosts
        .map((video) => LocalVideoModel.fromJson(video).toVideoPostEntity())
        .toList();

    videos.addAll(newVideos);
    initialLoading = false;
    notifyListeners();
  }
}
