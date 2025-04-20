import 'package:bzabcflutter/app/core/utils/cache_config.dart';
import 'package:bzabcflutter/app/core/values/app_constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class ImageContainer extends StatelessWidget {
  const ImageContainer({super.key, this.imageName, this.cacheKey});
  final String? imageName;
  final String? cacheKey;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: imageName != null
          ? CachedNetworkImage(
              cacheManager: cacheConfig('$cacheKey', 30),
              fit: BoxFit.contain,
              imageUrl: imageName!,
              placeholder: (context, url) => Shimmer(
                duration: const Duration(seconds: 2), //Default value
                interval:
                    const Duration(seconds: 1), //Default value: Duration(seconds: 0)
                color: Colors.white, //Default value
                colorOpacity: 0, //Default value
                enabled: true, //Default value
                direction: const ShimmerDirection.fromLeftToRight(), //Default Value
                child: Container(
                  color: Colors.grey[400]!,
                ),
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            )
          // Image.network(imageName!, fit: BoxFit.contain)
          : SvgPicture.asset(Images.kidpic, fit: BoxFit.contain),
    );
  }
}
