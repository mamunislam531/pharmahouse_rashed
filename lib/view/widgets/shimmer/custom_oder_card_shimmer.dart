import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CustomOrderCardShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          margin: EdgeInsets.all(10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _shimmerBox(width: MediaQuery.of(context).size.width - 150, height: 14),
                        const SizedBox(height: 4),
                        _shimmerBox(width: MediaQuery.of(context).size.width - 170, height: 12),
                        const SizedBox(height: 6),
                        _shimmerBox(width: MediaQuery.of(context).size.width - 190, height: 14),
                      ],
                    ),
                    Align(
                      alignment: Alignment.topCenter,
                      child: Card(
                        color: Colors.grey[300],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: _shimmerBox(width: MediaQuery.of(context).size.width / 4, height: 14),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Divider(height: 10, thickness: 1),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _shimmerBox(width: 80, height: 12),
                          const SizedBox(height: 4),
                          _shimmerBox(width: 120, height: 14),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        _iconShimmer(),
                        _shimmerBox(width: 30, height: 2),
                        _iconShimmer(),
                      ],
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _shimmerBox(width: 90, height: 12),
                          const SizedBox(height: 4),
                          _shimmerBox(width: 120, height: 14),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _shimmerBox({required double width, required double height}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }

  Widget _iconShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Icon(Icons.timelapse_rounded, color: Colors.grey[300]),
    );
  }
}
