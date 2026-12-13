//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:yougc_api/src/model/performance_money.dart';
import 'package:yougc_api/src/model/home_next_deadline.dart';
import 'package:yougc_api/src/model/brand_todo_counts.dart';
import 'package:yougc_api/src/model/home_best_content.dart';
import 'package:yougc_api/src/model/home_live_campaign.dart';
import 'package:json_annotation/json_annotation.dart';

part 'brand_home_view.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BrandHomeView {
  /// Returns a new [BrandHomeView] instance.
  BrandHomeView({

     this.todo,

     this.nextDeadline,

     this.escrow,

     this.escrowPayments,

     this.liveCampaign,

     this.bestContent,
  });

  @JsonKey(
    
    name: r'todo',
    required: false,
    includeIfNull: false,
  )


  final BrandTodoCounts? todo;



  @JsonKey(
    
    name: r'nextDeadline',
    required: false,
    includeIfNull: false,
  )


  final HomeNextDeadline? nextDeadline;



  @JsonKey(
    
    name: r'escrow',
    required: false,
    includeIfNull: false,
  )


  final List<PerformanceMoney>? escrow;



  @JsonKey(
    
    name: r'escrowPayments',
    required: false,
    includeIfNull: false,
  )


  final int? escrowPayments;



  @JsonKey(
    
    name: r'liveCampaign',
    required: false,
    includeIfNull: false,
  )


  final HomeLiveCampaign? liveCampaign;



  @JsonKey(
    
    name: r'bestContent',
    required: false,
    includeIfNull: false,
  )


  final HomeBestContent? bestContent;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BrandHomeView &&
      other.todo == todo &&
      other.nextDeadline == nextDeadline &&
      other.escrow == escrow &&
      other.escrowPayments == escrowPayments &&
      other.liveCampaign == liveCampaign &&
      other.bestContent == bestContent;

    @override
    int get hashCode =>
        todo.hashCode +
        nextDeadline.hashCode +
        escrow.hashCode +
        escrowPayments.hashCode +
        liveCampaign.hashCode +
        bestContent.hashCode;

  factory BrandHomeView.fromJson(Map<String, dynamic> json) => _$BrandHomeViewFromJson(json);

  Map<String, dynamic> toJson() => _$BrandHomeViewToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

