import 'package:freezed_annotation/freezed_annotation.dart';

import 'content_ids.dart';

part 'help_contact.freezed.dart';
part 'help_contact.g.dart';

@freezed
abstract class HelpContact with _$HelpContact {
  const factory HelpContact({
    required String id,
    required String name,
    required String description,
    required String? contact,
    required SourceId sourceId,
    String? lastCheckedOn,
  }) = _HelpContact;

  factory HelpContact.fromJson(Map<String, Object?> json) => _$HelpContactFromJson(json);
}
