import 'package:flutter/material.dart';
import 'package:toktik_app/domain/entities/video_post_entity.dart';
import 'package:toktik_app/presentation/widgets/shared/video_buttons.dart';
import 'package:toktik_app/presentation/widgets/video/fullscreen_player.dart';

class VideoScrollableView extends StatelessWidget {
  final List<VideoPostEntity> videos;

  const VideoScrollableView({super.key, required this.videos});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final VideoPostEntity video = videos[index];
        return Stack(
          children: [
            //Video player + gradient
            SizedBox.expand(
              child: FullscreenPlayer(
                videoUrl: video.videoUrl,
                caption: video.caption,
              ),
            ),

            //Buttons
            Positioned(
              bottom: 40,
              right: 20,
              child: VideoButtons(video: video),
            ),
          ],
        );
      },
    );
  }
}
