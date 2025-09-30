import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CustomDetailsShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 16,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              height: 200,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(150),
                ),
              ),
              child: Container(
                height: 14,
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(150),
                  ),
                ),
              ),
            ),
          ),
          Shimmer.fromColors(
            baseColor: Colors.grey[400]!,
            highlightColor: Colors.grey[350]!,
            child: Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(150),
                ),
              ),
              child: ListTile(
                isThreeLine: true,
                title: Container(height: 20, width: 120, color: Colors.grey[350]!),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 8),
                    Container(height: 18, width: 180, color: Colors.grey[400]!),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Container(height: 14, width: 100, color: Colors.grey[350]!),
                        SizedBox(width: 5),
                        Container(height: 14, width: 80, color: Colors.grey[350]!),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Shimmer.fromColors(
            baseColor: Colors.grey[400]!,
            highlightColor: Colors.grey[350]!,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 300,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Theme.of(context).textTheme.titleSmall!.color!.withAlpha(150),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Container(
                      height: 14,
                      width: MediaQuery.of(context).size.width - 200,
                      color: Colors.grey[350]!,
                    ),
                    Container(height: 14, color: Colors.grey[350]!),
                    Container(height: 14, color: Colors.grey[350]!),
                    Container(height: 14, color: Colors.grey[350]!),
                    Container(
                      height: 14,
                      width: MediaQuery.of(context).size.width - 150,
                      color: Colors.grey[350]!,
                    ),
                    Container(height: 14, color: Colors.grey[350]!),
                    Container(height: 14, color: Colors.grey[350]!),
                    Container(height: 14, color: Colors.grey[350]!),
                    Container(height: 14, color: Colors.grey[350]!),
                    Container(
                      height: 14,
                      width: MediaQuery.of(context).size.width - 130,
                      color: Colors.grey[350]!,
                    ),
                    Container(
                      height: 14,
                      width: MediaQuery.of(context).size.width - 150,
                      color: Colors.grey[350]!,
                    ),
                    Container(height: 14, color: Colors.grey[350]!),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
