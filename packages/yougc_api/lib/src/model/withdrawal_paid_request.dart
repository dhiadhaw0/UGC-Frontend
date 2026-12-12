//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'withdrawal_paid_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WithdrawalPaidRequest {
  /// Returns a new [WithdrawalPaidRequest] instance.
  WithdrawalPaidRequest({

    required  this.reference,

     this.note,
  });

  @JsonKey(
    
    name: r'reference',
    required: true,
    includeIfNull: false,
  )


  final String reference;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WithdrawalPaidRequest &&
      other.reference == reference &&
      other.note == note;

    @override
    int get hashCode =>
        reference.hashCode +
        note.hashCode;

  factory WithdrawalPaidRequest.fromJson(Map<String, dynamic> json) => _$WithdrawalPaidRequestFromJson(json);

  Map<String, dynamic> toJson() => _$WithdrawalPaidRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

