// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_board_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProjectBoardView _$ProjectBoardViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ProjectBoardView', json, ($checkedConvert) {
      final val = ProjectBoardView(
        bookingId: $checkedConvert('bookingId', (v) => v as String?),
        open: $checkedConvert('open', (v) => v as bool?),
        milestones: $checkedConvert(
          'milestones',
          (v) => (v as List<dynamic>?)
              ?.map((e) => MilestoneView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        tasks: $checkedConvert(
          'tasks',
          (v) => (v as List<dynamic>?)
              ?.map((e) => ProjectTaskView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProjectBoardViewToJson(ProjectBoardView instance) =>
    <String, dynamic>{
      'bookingId': ?instance.bookingId,
      'open': ?instance.open,
      'milestones': ?instance.milestones?.map((e) => e.toJson()).toList(),
      'tasks': ?instance.tasks?.map((e) => e.toJson()).toList(),
    };
