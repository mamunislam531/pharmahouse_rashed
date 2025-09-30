import 'package:pharmahouse/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:get/get.dart';

class CancellationPolicyView extends StatelessWidget {
  const CancellationPolicyView({super.key, required this.data});
  final String data;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: false,
        title: CustomTextWidget(
          text: 'Cancellation Policy'.tr,
          fontWeight: FontWeight.bold,
          fontColor: Theme.of(context).cardColor,
          fontSize: 16,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: HtmlWidget(data),
        ),
      ),
    );
  }
}
