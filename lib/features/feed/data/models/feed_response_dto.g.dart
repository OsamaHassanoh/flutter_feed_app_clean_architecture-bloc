// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeedResponseDTO _$FeedResponseDTOFromJson(Map<String, dynamic> json) =>
    FeedResponseDTO(
      data: (json['data'] as List<dynamic>)
          .map((e) => FeedSectionDTO.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FeedResponseDTOToJson(FeedResponseDTO instance) =>
    <String, dynamic>{
      'data': instance.data,
    };
