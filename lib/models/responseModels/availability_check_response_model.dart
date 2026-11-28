import 'package:freezed_annotation/freezed_annotation.dart';

part 'availability_check_response_model.freezed.dart';
part 'availability_check_response_model.g.dart';

@freezed
abstract class AvailabilityCheckResponse with _$AvailabilityCheckResponse {
  const factory AvailabilityCheckResponse({
    int? status,
    String? message,
    AvailabilityCheckData? data,
  }) = _AvailabilityCheckResponse;

  factory AvailabilityCheckResponse.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityCheckResponseFromJson(json);
}

@freezed
abstract class AvailabilityCheckData with _$AvailabilityCheckData {
  const factory AvailabilityCheckData({
    String? outletId,
    String? date,
    TimeRange? timeRange,
    AvailabilitySummary? summary,
    List<AvailabilityTable>? tables,
  }) = _AvailabilityCheckData;

  factory AvailabilityCheckData.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityCheckDataFromJson(json);
}

@freezed
abstract class TimeRange with _$TimeRange {
  const factory TimeRange({
    dynamic start,
    dynamic end,
    dynamic startFormatted,
    dynamic endFormatted,
  }) = _TimeRange;

  factory TimeRange.fromJson(Map<String, dynamic> json) =>
      _$TimeRangeFromJson(json);
}

@freezed
abstract class AvailabilitySummary with _$AvailabilitySummary {
  const factory AvailabilitySummary({
    dynamic totalTables,
    dynamic totalSeats,
    dynamic availableSeats,
    dynamic occupiedSeats,
    dynamic overallOccupancyRate,
  }) = _AvailabilitySummary;

  factory AvailabilitySummary.fromJson(Map<String, dynamic> json) =>
      _$AvailabilitySummaryFromJson(json);
}

@freezed
abstract class AvailabilityTable with _$AvailabilityTable {
  const factory AvailabilityTable({
    dynamic tableId,
    dynamic tableNumber,
    dynamic seatType,
    dynamic seatCapacity,
    dynamic isGloballyAvailable,
    dynamic totalSeats,
    dynamic availableSeats,
    dynamic occupiedSeats,
    dynamic occupancyRate,
    List<AvailabilitySeat>? seats,
  }) = _AvailabilityTable;

  factory AvailabilityTable.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityTableFromJson(json);
}

@freezed
abstract class AvailabilitySeat with _$AvailabilitySeat {
  const factory AvailabilitySeat({
    dynamic seatId,
    dynamic seatNumber,
    dynamic seatType,
    AvailabilityCharges? charges,
    dynamic isGloballyAvailable,
    dynamic isAvailable,
    List<dynamic>? bookedSlots,
    List<AvailableSlot>? availableSlots,
    dynamic bookedHours,
    dynamic availableHours,
    dynamic occupancyPercentage,
  }) = _AvailabilitySeat;

  factory AvailabilitySeat.fromJson(Map<String, dynamic> json) =>
      _$AvailabilitySeatFromJson(json);
}

@freezed
abstract class AvailabilityCharges with _$AvailabilityCharges {
  const factory AvailabilityCharges({
    dynamic perHour,
    @JsonKey(name: '_id') String? id,
    dynamic createdAt,
    dynamic updatedAt,
  }) = _AvailabilityCharges;

  factory AvailabilityCharges.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityChargesFromJson(json);
}

@freezed
abstract class AvailableSlot with _$AvailableSlot {
  const factory AvailableSlot({
    dynamic start,
    dynamic end,
    dynamic startFormatted,
    dynamic endFormatted,
    dynamic durationHours,
  }) = _AvailableSlot;

  factory AvailableSlot.fromJson(Map<String, dynamic> json) =>
      _$AvailableSlotFromJson(json);
}
