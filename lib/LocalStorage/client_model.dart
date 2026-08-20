class Client {
  final int? id;
  final String name;
  final String phoneNumber;
  final String visitDate;
  final String currentLocation;
  final String address;
  final String status;
  final String remarks;

  Client({
    this.id,
    required this.name,
    required this.phoneNumber,
    required this.visitDate,
    required this.currentLocation,
    required this.address,
    required this.status,
    required this.remarks,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'visitDate': visitDate,
      'currentLocation': currentLocation,
      'address': address,
      'status': status,
      'remarks': remarks,
    };
  }

  factory Client.fromMap(Map<String, dynamic> map) {
    return Client(
      id: map['id'],
      name: map['name'],
      phoneNumber: map['phoneNumber'],
      visitDate: map['visitDate'],
      currentLocation: map['currentLocation'],
      address: map['address'],
      status: map['status'],
      remarks: map['remarks'],
    );
  }

  Client copyWith({
    int? id,
    String? name,
    String? phoneNumber,
    String? visitDate,
    String? currentLocation,
    String? address,
    String? status,
    String? remarks,
  }) {
    return Client(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      visitDate: visitDate ?? this.visitDate,
      currentLocation: currentLocation ?? this.currentLocation,
      address: address ?? this.address,
      status: status ?? this.status,
      remarks: remarks ?? this.remarks,
    );
  }
}
