import '../presentation/widget/base_component.dart';
import '../presentation/widget/dynamic_textfield_widget.dart';

class Dynamic_Form_model {
  Formula? formula;
  List<Forms>? forms;
  List<Options>? options;

  Dynamic_Form_model({this.formula, this.forms});

  Dynamic_Form_model.fromJson(Map<String, dynamic> json) {
    formula = json['formula'] != null ? new Formula.fromJson(json['formula']) : null;
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
    if (json['forms'] != null) {
      forms = <Forms>[];
      json['forms'].forEach((v) {
        forms!.add(new Forms.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (formula != null) {
      data['formula'] = formula!.toJson();
    }
    if (forms != null) {
      data['forms'] = forms!.map((v) => v.toJson()).toList();
    }
    if (options != null) {
      data['options'] = options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Formula {
  String? business;
  String? personal;

  Formula({this.business, this.personal});

  Formula.fromJson(Map<String, dynamic> json) {
    business = json['business'];
    personal = json['Personal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['business'] = business;
    data['Personal'] = personal;
    return data;
  }
}

class Forms {
  String? iD;
  String? controller;
  String? type;
  String? label;
  bool? isMandotory;
  List<String>? option;
  int? maxLength;
  String? key;

  Forms({this.iD, this.controller, this.type, this.label, this.isMandotory, this.maxLength, this.key});

  Forms.fromJson(Map<String, dynamic> json) {
    iD = json['ID'];
    controller = json['controller'];
    type = json['type'];
    label = json['label'];
    isMandotory = json['isMandotory'];
    maxLength = json['maxLength'];
    if (json['option'] != null) {
      option = <String>[];
      json['option'].forEach((v) {
        option!.add(v);
      });
    }
    key = json['key'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ID'] = iD;
    data['controller'] = controller;
    data['type'] = type;
    data['label'] = label;
    if (option != null) {
      data['option'] = option!.toList();
    }
    data['isMandotory'] = isMandotory;
    data['maxLength'] = maxLength;
    data['key'] = key;
    return data;
  }

  Future<BaseComponent> returnFormControl() async {
    return DynamicTextfieldWidget(label: label, type: type, id: iD, isMandatory: isMandotory, initialValue: "");
  }
}

class Options {
  String? formType;
  String? title;
  String? iD;

  Options({this.formType, this.title, this.iD});

  Options.fromJson(Map<String, dynamic> json) {
    formType = json['formType'];
    title = json['title'];
    iD = json['ID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['formType'] = formType;
    data['title'] = title;
    data['ID'] = iD;
    return data;
  }
}
