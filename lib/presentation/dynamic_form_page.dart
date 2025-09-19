import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sample/presentation/utils/colors.dart';
import 'package:sample/presentation/widget/base_component.dart';

import '../model/dynamic_model.dart';

class DynamicFormPage extends StatefulWidget {
  const DynamicFormPage({super.key});

  @override
  State<DynamicFormPage> createState() => _DynamicFormPageState();
}

class _DynamicFormPageState extends State<DynamicFormPage> {
  List<BaseComponent> _formControls = [];

  List<Options> options = [];
  List<Forms> forms = [];
  String? selectedValue;
  double? showSumValue;

  bool isLoading = false;
  bool isLoaded = false;

  Future<Dynamic_Form_model> loadJson() async {
    String data = await rootBundle.loadString('assets/dynamic.json');
    return Dynamic_Form_model.fromJson(jsonDecode(data));
  }

  Future<void> _initControls() async {
    isLoading = true;
    Dynamic_Form_model model = await loadJson();
    options = model.options ?? [];
    options.map((e) => print("${e.formType}"));
    forms = model.forms ?? [];
    isLoading = false;
    setState(() {});
  }

  void loadListBasedOnChange() async {
    isLoaded = true;
    for (var e in forms) {
      if (e.iD == selectedValue) {
        print("Print $e");
        final control = await e.returnFormControl();
        _formControls.add(control);
      }
    }
    isLoaded = false;
    setState(() {});
  }

  double addValues() {
    double sum = 0;
    for (var c in _formControls) {
      if (c.id == selectedValue) {
        final val = double.tryParse(c.getOverAllValue().toString()) ?? 0;
        sum += val;
      }
    }
    return sum;
  }

  @override
  void initState() {
    _initControls();
    super.initState();
  }

  final key = GlobalKey<FormState>();

  void onChangeFunc(String? v){
    selectedValue = v;
    _formControls = [];
    showSumValue = null;
    loadListBasedOnChange();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Size _size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: isLoading
          ? Center(child: CircularProgressIndicator.adaptive())
          : SafeArea(
              child: Form(
                key: key,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: DropdownButton(
                        value: selectedValue,
                        menuMaxHeight: _size.height * 0.5,
                        menuWidth: _size.width * 0.5,
                        items: options
                            .map((Options e) => DropdownMenuItem<String>(value: e.iD, child: Text('${e.title}')))
                            .toList(),
                        onChanged: onChangeFunc,
                      ),
                    ),

                    if (selectedValue != null)
                      _listing(),

                    if (showSumValue != null)
                      Text(
                        "Overall Returns ${(showSumValue ?? 0)?.round()}",
                        style: TextStyle(fontSize: 30, color: ProjectColors.textColor),
                      ),
                    if (selectedValue != null) SizedBox(height: 10),
                    if (selectedValue != null)
                      _button(_size)
                  ],
                ),
              ),
            ),
    );
  }

  Widget _listing(){
    return Expanded(
      child: isLoaded
          ? Center(child: CircularProgressIndicator.adaptive())
          : ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          var e = _formControls[index];
          return e.renderingUI(context);
        },
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(height: 30);
        },
        itemCount: _formControls.length,
      ),
    );
  }

  Widget _button(Size _size){
    return  MaterialButton(
      minWidth: _size.width * 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
      color: ProjectColors.buttonColor,
      onPressed: () {
        if (key.currentState?.validate() != true) {
          return;
        }
        print("CHECK");

        showSumValue = addValues();

        setState(() {});
      },
      child: Text("Check", style: TextStyle(color: ProjectColors.whiteColor)),
    );
  }

}


