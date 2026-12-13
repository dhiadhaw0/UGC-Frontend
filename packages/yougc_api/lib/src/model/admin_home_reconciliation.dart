//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/admin_home_check.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_home_reconciliation.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminHomeReconciliation {
  /// Returns a new [AdminHomeReconciliation] instance.
  AdminHomeReconciliation({

     this.consistent,

     this.checks,
  });

  @JsonKey(
    
    name: r'consistent',
    required: false,
    includeIfNull: false,
  )


  final bool? consistent;



  @JsonKey(
    
    name: r'checks',
    required: false,
    includeIfNull: false,
  )


  final List<AdminHomeCheck>? checks;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminHomeReconciliation &&
      other.consistent == consistent &&
      other.checks == checks;

    @override
    int get hashCode =>
        consistent.hashCode +
        checks.hashCode;

  factory AdminHomeReconciliation.fromJson(Map<String, dynamic> json) => _$AdminHomeReconciliationFromJson(json);

  Map<String, dynamic> toJson() => _$AdminHomeReconciliationToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

