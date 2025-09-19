import 'package:flutter/cupertino.dart';

abstract class BaseComponent<T> {
  final String? id;
  final String? label;
  final bool? isMandatory;
  final String? type;
  final int? maxLength;
  final String? initialValue;
  final String? key;
  final Function(dynamic)? onChange;
  const BaseComponent({
    this.id,
    this.label,
    this.isMandatory,
    this.type,
    this.maxLength,
    this.key,
    this.onChange,
    this.initialValue,
  });

  @protected
  Future<dynamic> onInit() async {}

  Widget renderingUI(BuildContext context);

  T? getOverAllValue();
}
