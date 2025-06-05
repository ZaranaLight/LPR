class TripStop {
  final String name;
  final String address;
  final int remainingSeconds;
  final int status;
  final DateTime? pickupTime;
  final DateTime? dropOffTime;

  TripStop({
    required this.name,
    required this.address,
    required this.remainingSeconds,
    required this.status,
    this.pickupTime,
    this.dropOffTime,
  });

  TripStop copyWith({
    String? name,
    String? address,
    int? remainingSeconds,
    int? status,
    DateTime? pickupTime,
    DateTime? dropOffTime,
  }) {
    return TripStop(
      name: name ?? this.name,
      address: address ?? this.address,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      status: status ?? this.status,
      pickupTime: pickupTime ?? this.pickupTime,
      dropOffTime: dropOffTime ?? this.dropOffTime,
    );
  }

  @override
  String toString() {
    return 'TripStop(name: $name, remainingSeconds: $remainingSeconds, status: $status)';
  }
}
