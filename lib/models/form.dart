class FormData {
  List<FormField> formFields;

  FormData({required this.formFields});

  factory FormData.fromJson(Map<String, dynamic> json) {
    List<FormField> fields = [];
    if (json['form_fields'] != null) {
      fields = List<FormField>.from(
        json['form_fields'].map((field) => FormField.fromJson(field)),
      );
    }
    return FormData(formFields: fields);
  }
}

class FormField {
  String type;
  bool required;
  String label;
  String className;
  String name;
  bool access;
  String? subtype;
  bool? multiple;
  List<SelectValue>? values;

  FormField({
    required this.type,
    required this.required,
    required this.label,
    required this.className,
    required this.name,
    required this.access,
    this.subtype,
    this.multiple,
    this.values,
  });

  factory FormField.fromJson(Map<String, dynamic> json) {
    List<SelectValue>? selectValues;
    if (json['values'] != null) {
      selectValues = List<SelectValue>.from(
        json['values'].map((value) => SelectValue.fromJson(value)),
      );
    }
    return FormField(
      type: json['type'],
      required: json['required'],
      label: json['label'],
      className: json['className'],
      name: json['name'],
      access: json['access'],
      subtype: json['subtype'],
      multiple: json['multiple'],
      values: selectValues,
    );
  }
}

class SelectValue {
  String label;
  String value;
  bool selected;

  SelectValue({
    required this.label,
    required this.value,
    required this.selected,
  });

  factory SelectValue.fromJson(Map<String, dynamic> json) {
    return SelectValue(
      label: json['label'],
      value: json['value'],
      selected: json['selected'],
    );
  }
}
