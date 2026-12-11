//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'audit_log_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AuditLogView {
  /// Returns a new [AuditLogView] instance.
  AuditLogView({

     this.id,

     this.actorId,

     this.action,

     this.entityType,

     this.entityId,

     this.before,

     this.after,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'actorId',
    required: false,
    includeIfNull: false,
  )


  final String? actorId;



  @JsonKey(
    
    name: r'action',
    required: false,
    includeIfNull: false,
  )


  final String? action;



  @JsonKey(
    
    name: r'entityType',
    required: false,
    includeIfNull: false,
  )


  final String? entityType;



  @JsonKey(
    
    name: r'entityId',
    required: false,
    includeIfNull: false,
  )


  final String? entityId;



  @JsonKey(
    
    name: r'before',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? before;



  @JsonKey(
    
    name: r'after',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? after;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AuditLogView &&
      other.id == id &&
      other.actorId == actorId &&
      other.action == action &&
      other.entityType == entityType &&
      other.entityId == entityId &&
      other.before == before &&
      other.after == after &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        actorId.hashCode +
        action.hashCode +
        entityType.hashCode +
        entityId.hashCode +
        before.hashCode +
        after.hashCode +
        createdAt.hashCode;

  factory AuditLogView.fromJson(Map<String, dynamic> json) => _$AuditLogViewFromJson(json);

  Map<String, dynamic> toJson() => _$AuditLogViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

