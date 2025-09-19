import 'package:flutter/material.dart';

import 'base_component.dart';

class DynamicTextfieldWidget extends BaseComponent<String> {
  DynamicTextfieldWidget({
    super.key,
    String? id,
    String? label,
    bool? isMandatory,
    String? type,
    int? maxLength,
    String? initialValue,
    Function(dynamic)? onChange,
  }) : super(
         id: id,
         label: label,
         isMandatory: isMandatory,
         type: type,
         maxLength: maxLength,
         initialValue: initialValue,
         onChange: onChange,
       );

  final TextEditingController controller = TextEditingController();

  @override
  Future onInit() {
    controller.text = initialValue ?? "";
    return super.onInit();
  }

  @override
  getOverAllValue() {
    return controller.text;
  }

  @override
  Widget renderingUI(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: (v) => onChange?.call(v),
      maxLength: maxLength,
      keyboardType: type == "text" ?  TextInputType.text : TextInputType.number,
      onTapUpOutside: (v) =>  FocusManager.instance.primaryFocus?.unfocus(),
      textInputAction: TextInputAction.next,
      validator: (v){
        if (isMandatory == true && (v == null || v.isEmpty)) {
          return '${label} is required';
        }
        return null;

      },

      style: const TextStyle(fontSize: 14, color: Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}
