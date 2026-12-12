//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/contract_signature_view.dart';
import 'package:yougc_api/src/model/contract_status.dart';
import 'package:yougc_api/src/model/usage_scope.dart';
import 'package:json_annotation/json_annotation.dart';

part 'contract_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ContractView {
  /// Returns a new [ContractView] instance.
  ContractView({

     this.id,

     this.bookingId,

     this.creatorId,

     this.creatorName,

     this.templateId,

     this.language,

     this.title,

     this.body,

     this.usageScopes,

     this.territoryCodes,

     this.worldwide,

     this.perpetual,

     this.usageMonths,

     this.exclusivityMonths,

     this.exclusivityNote,

     this.fee,

     this.currency,

     this.status,

     this.version,

     this.contentHash,

     this.proposedAt,

     this.declineReason,

     this.declinedAt,

     this.signatures,

     this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'bookingId',
    required: false,
    includeIfNull: false,
  )


  final String? bookingId;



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
    
    name: r'templateId',
    required: false,
    includeIfNull: false,
  )


  final String? templateId;



  @JsonKey(
    
    name: r'language',
    required: false,
    includeIfNull: false,
  )


  final String? language;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'body',
    required: false,
    includeIfNull: false,
  )


  final String? body;



  @JsonKey(
    
    name: r'usageScopes',
    required: false,
    includeIfNull: false,
  )


  final List<UsageScope>? usageScopes;



  @JsonKey(
    
    name: r'territoryCodes',
    required: false,
    includeIfNull: false,
  )


  final List<String>? territoryCodes;



  @JsonKey(
    
    name: r'worldwide',
    required: false,
    includeIfNull: false,
  )


  final bool? worldwide;



  @JsonKey(
    
    name: r'perpetual',
    required: false,
    includeIfNull: false,
  )


  final bool? perpetual;



  @JsonKey(
    
    name: r'usageMonths',
    required: false,
    includeIfNull: false,
  )


  final int? usageMonths;



  @JsonKey(
    
    name: r'exclusivityMonths',
    required: false,
    includeIfNull: false,
  )


  final int? exclusivityMonths;



  @JsonKey(
    
    name: r'exclusivityNote',
    required: false,
    includeIfNull: false,
  )


  final String? exclusivityNote;



  @JsonKey(
    
    name: r'fee',
    required: false,
    includeIfNull: false,
  )


  final num? fee;



  @JsonKey(
    
    name: r'currency',
    required: false,
    includeIfNull: false,
  )


  final String? currency;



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
    
    name: r'contentHash',
    required: false,
    includeIfNull: false,
  )


  final String? contentHash;



  @JsonKey(
    
    name: r'proposedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? proposedAt;



  @JsonKey(
    
    name: r'declineReason',
    required: false,
    includeIfNull: false,
  )


  final String? declineReason;



  @JsonKey(
    
    name: r'declinedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? declinedAt;



  @JsonKey(
    
    name: r'signatures',
    required: false,
    includeIfNull: false,
  )


  final List<ContractSignatureView>? signatures;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ContractView &&
      other.id == id &&
      other.bookingId == bookingId &&
      other.creatorId == creatorId &&
      other.creatorName == creatorName &&
      other.templateId == templateId &&
      other.language == language &&
      other.title == title &&
      other.body == body &&
      other.usageScopes == usageScopes &&
      other.territoryCodes == territoryCodes &&
      other.worldwide == worldwide &&
      other.perpetual == perpetual &&
      other.usageMonths == usageMonths &&
      other.exclusivityMonths == exclusivityMonths &&
      other.exclusivityNote == exclusivityNote &&
      other.fee == fee &&
      other.currency == currency &&
      other.status == status &&
      other.version == version &&
      other.contentHash == contentHash &&
      other.proposedAt == proposedAt &&
      other.declineReason == declineReason &&
      other.declinedAt == declinedAt &&
      other.signatures == signatures &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        bookingId.hashCode +
        creatorId.hashCode +
        creatorName.hashCode +
        templateId.hashCode +
        language.hashCode +
        title.hashCode +
        body.hashCode +
        usageScopes.hashCode +
        territoryCodes.hashCode +
        worldwide.hashCode +
        perpetual.hashCode +
        usageMonths.hashCode +
        exclusivityMonths.hashCode +
        exclusivityNote.hashCode +
        fee.hashCode +
        currency.hashCode +
        status.hashCode +
        version.hashCode +
        contentHash.hashCode +
        proposedAt.hashCode +
        declineReason.hashCode +
        declinedAt.hashCode +
        signatures.hashCode +
        createdAt.hashCode;

  factory ContractView.fromJson(Map<String, dynamic> json) => _$ContractViewFromJson(json);

  Map<String, dynamic> toJson() => _$ContractViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

