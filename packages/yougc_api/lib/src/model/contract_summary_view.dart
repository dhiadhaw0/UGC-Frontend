//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/contract_status.dart';
import 'package:json_annotation/json_annotation.dart';

part 'contract_summary_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractSummaryView {
  /// Returns a new [ContractSummaryView] instance.
  ContractSummaryView({

     this.id,

     this.creatorId,

     this.creatorName,

     this.title,

     this.status,

     this.version,

     this.signedByBrand,

     this.signedByCreator,

     this.proposedAt,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'creatorId',
    required: false,
    includeIfNull: false,
  )


  final String? creatorId;



  @JsonKey(
    
    name: r'creatorName',
    required: false,
    includeIfNull: false,
  )


  final String? creatorName;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  unknownEnumValue: ContractStatus.unknownDefaultOpenApi,
  )


  final ContractStatus? status;



  @JsonKey(
    
    name: r'version',
    required: false,
    includeIfNull: false,
  )


  final int? version;



  @JsonKey(
    
    name: r'signedByBrand',
    required: false,
    includeIfNull: false,
  )


  final bool? signedByBrand;



  @JsonKey(
    
    name: r'signedByCreator',
    required: false,
    includeIfNull: false,
  )


  final bool? signedByCreator;



  @JsonKey(
    
    name: r'proposedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? proposedAt;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractSummaryView &&
      other.id == id &&
      other.creatorId == creatorId &&
      other.creatorName == creatorName &&
      other.title == title &&
      other.status == status &&
      other.version == version &&
      other.signedByBrand == signedByBrand &&
      other.signedByCreator == signedByCreator &&
      other.proposedAt == proposedAt &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        creatorId.hashCode +
        creatorName.hashCode +
        title.hashCode +
        status.hashCode +
        version.hashCode +
        signedByBrand.hashCode +
        signedByCreator.hashCode +
        proposedAt.hashCode +
        createdAt.hashCode;

  factory ContractSummaryView.fromJson(Map<String, dynamic> json) => _$ContractSummaryViewFromJson(json);

  Map<String, dynamic> toJson() => _$ContractSummaryViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

