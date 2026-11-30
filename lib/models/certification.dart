import 'package:json_annotation/json_annotation.dart';

part 'certification.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Certification {
  const Certification({
    this.id,
    required this.title,
    required this.issuer,
    this.credentialUrl = '',
    required this.issuedAt,
    this.isVerified = false,
    this.starCount = 0,
  });

  factory Certification.fromJson(Map<String, dynamic> json) =>
      _$CertificationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String issuer;
  @JsonKey(defaultValue: '')
  final String credentialUrl;
  @JsonKey(toJson: _dateToJson)
  final DateTime issuedAt;
  @JsonKey(defaultValue: false)
  final bool isVerified;
  @JsonKey(defaultValue: 0, includeToJson: false)
  final int starCount;

  static String _dateToJson(DateTime date) =>
      date.toIso8601String().split('T').first;

  Map<String, dynamic> toJson() => _$CertificationToJson(this);
}
