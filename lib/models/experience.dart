import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio experience item synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    this.id,
    required this.title,
    required this.description,
    this.category = 'full-time',
    this.thumbnail,
    this.startedAt = '',
    this.endedAt,
    this.isOngoing = true,
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;

  @JsonKey(defaultValue: '')
  final String title;

  @JsonKey(defaultValue: '')
  final String description;

  @JsonKey(defaultValue: 'full-time')
  final String category;

  @JsonKey(includeIfNull: false)
  final String? thumbnail;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String startedAt;

  @JsonKey(includeIfNull: false)
  final String? endedAt;

  @JsonKey(includeToJson: false, defaultValue: true)
  final bool isOngoing;

  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;

  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;

  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  String get categoryLabel {
    switch (category.toLowerCase()) {
      case 'internship':
        return 'Internship';
      case 'research':
        return 'Research';
      case 'volunteer':
        return 'Volunteer';
      case 'part-time':
        return 'Part-Time';
      case 'full-time':
        return 'Full-Time';
      case 'freelance':
        return 'Freelance';
      default:
        return category;
    }
  }

  String get formattedStartedAt => _formatIsoDate(startedAt);

  String get formattedEndedAt {
    if (isOngoing || endedAt == null || endedAt!.isEmpty) {
      return 'Sekarang';
    }
    return _formatIsoDate(endedAt!);
  }

  static String _formatIsoDate(String raw) {
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return raw;
    final local = parsed.toLocal();
    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    return '${local.year}-$month-$day';
  }

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
