import 'package:equatable/equatable.dart';

class HydrationModel extends Equatable {
  final DateTime date;
  final double consumedLiters;

  const HydrationModel({required this.date, required this.consumedLiters});

  factory HydrationModel.fromJson(Map<String, dynamic> json) {
    return HydrationModel(
      date: DateTime.parse(json['date']),
      consumedLiters: (json['consumedLiters'] as num).toDouble(),
    );
  }

  @override
  String toString() =>
      'HydrationModel(date: $date, consumedLiters: $consumedLiters)';

  @override
  List<Object> get props => [date, consumedLiters];
}
