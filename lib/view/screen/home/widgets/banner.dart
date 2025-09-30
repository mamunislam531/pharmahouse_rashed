import 'package:carousel_slider/carousel_slider.dart';
import 'package:pharmahouse/view/widgets/shimmer/custom_banner_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerSlider extends StatelessWidget {
  final dynamic controller;
  final double? sliderViewportFraction;

  const BannerSlider({
    super.key,
    required this.controller,
    this.sliderViewportFraction,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return  CustomShimmerBanner();
      }

      return Column(
        children: [
          CarouselSlider.builder(
            itemCount: controller.imageUrls.length,
            itemBuilder: (context, index, realIndex) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150, // Fixed height for better layout
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Image.network(
                    controller.imageUrls[index],
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(child: CircularProgressIndicator());
                    },
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 150, // Ensure consistent height
              initialPage: controller.currentIndex.value,
              enableInfiniteScroll: false,
              autoPlay: true,
              enlargeCenterPage: true,
              onPageChanged: (index, reason) => controller.updateIndex(index),
              viewportFraction: sliderViewportFraction ?? 1,
            ),
          ),
          const SizedBox(height: 5),
          Obx(
                () => AnimatedSmoothIndicator(
              activeIndex: controller.currentIndex.value.isNaN ? 0 : (controller.currentIndex.value ?? 0),
              count: controller.imageUrls.isNotEmpty ? controller.imageUrls.length : 1,
              effect: ExpandingDotsEffect(
                dotHeight: 5,
                dotWidth: 10,
                spacing: 6,
                expansionFactor: 3,
                activeDotColor: Theme.of(context).primaryColor,
                dotColor: Colors.grey.shade400,
              ),
            ),
          ),

        ],
      );
    });
  }
}
