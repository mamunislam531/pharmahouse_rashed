import 'package:flutter/material.dart';

class CustomLoadingButtonWidget extends StatelessWidget {
  const CustomLoadingButtonWidget({
    super.key,
    this.horizontal,
    this.vertical,
    this.buttonColor,
    this.width,
    this.borderRadius,
    this.borderSideColor,
  });

  final double? horizontal;
  final double? vertical;
  final Color? buttonColor;
  final double? width;
  final double? borderRadius;
  final Color? borderSideColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.white,
      borderRadius: BorderRadius.circular(borderRadius ?? 10),
      onTap: () {},
      child: Card(
        elevation: 0,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
          borderSide: BorderSide(
            color: borderSideColor ?? Theme.of(context).primaryColor,
          ),
        ),
        color: buttonColor ?? Theme.of(context).primaryColor,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontal ?? 20, 
            vertical: vertical ?? 7
          ),
          child: SizedBox(
            width: width,
            child: Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
