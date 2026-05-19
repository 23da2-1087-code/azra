import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  final String imageUrl;
  final double height;
  final double width;

  const ProductImage({
    super.key,
    required this.imageUrl,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final source = imageUrl.trim();
    if (source.isEmpty) {
      return _ImageFallback(height: height, width: width);
    }

    if (source.startsWith('assets/')) {
      return Image.asset(
        source,
        height: height,
        width: width,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _ImageFallback(height: height, width: width);
        },
      );
    }

    return Image.network(
      source,
      height: height,
      width: width,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;

        return Container(
          height: height,
          width: width,
          color: const Color(0xFFEDE8FA),
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return _ImageFallback(height: height, width: width);
      },
    );
  }
}

class _ImageFallback extends StatelessWidget {
  final double height;
  final double width;

  const _ImageFallback({required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      color: const Color(0xFFEDE8FA),
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: Color(0xFF6C3DF4),
        size: 42,
      ),
    );
  }
}
