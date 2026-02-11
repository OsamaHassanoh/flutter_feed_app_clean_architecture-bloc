// Data Layer - Data Transfer Object (DTO)
// Represents API response structure

import 'package:json_annotation/json_annotation.dart';
import 'feed_section_dto.dart';

part 'feed_response_dto.g.dart';

@JsonSerializable()
class FeedResponseDTO {
  final List<FeedSectionDTO> data;

  const FeedResponseDTO({
    required this.data,
  });

  factory FeedResponseDTO.fromJson(Map<String, dynamic> json) =>
      _$FeedResponseDTOFromJson(json);

  Map<String, dynamic> toJson() => _$FeedResponseDTOToJson(this);
}
