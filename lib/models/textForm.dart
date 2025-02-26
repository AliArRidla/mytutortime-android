class FormField {
  String type;
  bool required;
  String label;
  String className;
  String name;
  bool access;
  String? subtype;

  FormField({
    required this.type,
    required this.required,
    required this.label,
    required this.className,
    required this.name,
    required this.access,
    this.subtype,
  });

  factory FormField.fromJson(Map<String, dynamic> json) {
    return FormField(
      type: json['type'],
      required: json['required'],
      label: json['label'],
      className: json['className'],
      name: json['name'],
      access: json['access'],
      subtype: json['subtype'],
    );
  }
}
