class ClassName {
  int? id;
  int? gradeId;
  String? locale;
  String? className;

  ClassName({
    this.id,
    this.gradeId,
    this.locale,
    this.className,
  });

  factory ClassName.fromJson(dynamic json) {
    return ClassName(
      id: json['id'],
      gradeId: json['grade_id'],
      locale: json['locale'],
      className: json['class_name'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'grade_id': gradeId,
        'locale': locale,
        'class_name': className,
      };
}
