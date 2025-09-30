import 'package:carousel_slider/carousel_slider.dart';
import 'package:pharmahouse/view/widgets/shimmer/custom_product_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ImageSlider extends StatelessWidget {
  final dynamic controller;

  final double? sliderViewportFraction;

  const ImageSlider({
    super.key,
    required this.controller,
    this.sliderViewportFraction,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        if (controller.isLoading.value) {
          return CustomImageShimmer();
        }

        if (controller.imageUrls.isEmpty) {
          return SizedBox(
            height: 200,
            child: const Center(
              child: Icon(Icons.image_not_supported),
            ),
          );
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CarouselSlider.builder(
                itemCount: controller.imageUrls.length,
                itemBuilder: (context, index, realIndex) {
                  return Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black26),
                      image: DecorationImage(
                        image: NetworkImage(controller.imageUrls[index]),
                        fit: BoxFit.fill,
                        onError: (error, stackTrace) => const Icon(Icons.broken_image, size: 50),
                      ),
                    ),
                  );
                },
                options: CarouselOptions(
                  initialPage: controller.currentIndex.value,
                  enableInfiniteScroll: false,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  onPageChanged: (index, reason) => controller.updateIndex(index),
                  viewportFraction: sliderViewportFraction ?? 1,
                ),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: controller.imageUrls
                    .asMap()
                    .entries
                    .map<Widget>(
                      (entry) => GestureDetector(
                        onTap: () => controller.updateIndex(entry.key),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 600),
                          width: 40.0,
                          height: 40.0,
                          margin: const EdgeInsets.symmetric(horizontal: 4.0),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: controller.currentIndex.value == entry.key ? Theme.of(context).primaryColor : Colors.black12,
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                            image: DecorationImage(
                              image: NetworkImage(controller.imageUrls[entry.key]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            SizedBox(height: 10)
          ],
        );
      },
    );
  }
}
