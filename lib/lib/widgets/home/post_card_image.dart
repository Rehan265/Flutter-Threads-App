import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:threads/models/post_model.dart';
import 'package:threads/utils/helpers.dart';

class PostCardImage extends StatelessWidget {
  final PostModel post;
  const PostCardImage({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: context.height * 0.60,
            maxWidth: context.width,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(
              10,
            ),
            child: Image.network(
              getS3Url(post.image)!,
            ),
          ),
        ),
        const SizedBox(
          height: 4,
        ),
      ],
    );
  }
}
