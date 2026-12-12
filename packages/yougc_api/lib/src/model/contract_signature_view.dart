//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'contract_signature_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractSignatureView {
  /// Returns a new [ContractSignatureView] instance.
  ContractSignatureView({

     this.role,

     this.signedName,

     this.signedAt,
  });

  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  )


  final String? role;



  @JsonKey(
    
    name: r'signedName',
    required: false,
    includeIfNull: false,
  )


  final String? signedName;



  @JsonKey(
    
    name: r'signedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? signedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractSignatureView &&
      other.role == role &&
      other.signedName == signedName &&
      other.signedAt == signedAt;

    @override
    int get hashCode =>
        role.hashCode +
        signedName.hashCode +
        signedAt.hashCode;

  factory ContractSignatureView.fromJson(Map<String, dynamic> json) => _$ContractSignatureViewFromJson(json);

  Map<String, dynamic> toJson() => _$ContractSignatureViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

