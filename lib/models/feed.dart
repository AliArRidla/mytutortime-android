import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

export 'child.dart';

class Feed {
  int? id;
  dynamic title;
  String? imageUrl;
  dynamic tags;
  String? description;
  int? createdBy;
  String? createdAt;
  String? updatedAt;
  String? schoolName;
  String? className;

  Feed({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.tags,
    required this.description,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.schoolName,
    required this.className,
  });

  Map<String, dynamic> toJson() => {
        // final Map<String, dynamic> data = new Map<String, dynamic>();
        // data['id'] = this.id;
        // data['title'] = this.title;
        // data['image_url'] = this.imageUrl;
        // data['tags'] = this.tags;
        // data['description'] = this.description;
        // data['created_by'] = this.createdBy;
        // data['created_at'] = this.createdAt;
        // data['updated_at'] = this.updatedAt;
        // data['school_name'] = this.schoolName;
        // data['class_name'] = this.className;
        // return data;
        'id': this.id,
        'title': this.title,
        'image_url': this.imageUrl,
        'tags': this.tags,
        'description': this.description,
        'created_by': this.createdBy,
        'created_at': this.createdAt,
        'updated_at': this.updatedAt,
        'school_name': this.schoolName,
        'class_name': this.className,
      };

  Feed.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    imageUrl = json['image_url'];
    tags = json['tags'] ;
    description = json['description'];
    createdBy = json['created_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    schoolName = json['school_name'];
    className = json['class_name'];
  }
}
