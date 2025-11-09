import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:threads/models/post_model.dart';
import 'package:threads/routes/routes_names.dart';
import 'package:threads/utils/helpers.dart';
import 'package:threads/widgets/home/post_card_bottom_bar.dart';
import 'package:threads/widgets/home/post_card_image.dart';
import 'package:threads/widgets/home/post_card_top_bar.dart';
import 'package:threads/widgets/profile/image_circle.dart';

class ThreadCard extends StatelessWidget {
  final PostModel post;
  const ThreadCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 20,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: context.width * 0.12,
                child: GestureDetector(
                  onTap: () {
                    Get.toNamed(
                      RoutesNames.showUserProfile,
                      arguments: post.userId,
                    );
                  },
                  child: ImageCircle(
                    url: getS3Url(
                      post.users!.metadata?.image,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              SizedBox(
                width: context.width * 0.8,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        PostCardTopBar(
                          post: post,
                        ),
                        if (post.image != null)
                          GestureDetector(
                            onTap: () {
                              Get.toNamed(RoutesNames.showPostImage,
                                  arguments: post.image!);
                            },
                            child: PostCardImage(
                              post: post,
                            ),
                          ),
                      ],
                    ),
                    PostCardBottomBar(
                      post: post,
                    )
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          const Divider(
            color: Color(
              0xff242424,
            ),
          ),
        ],
      ),
    );
  }
}
