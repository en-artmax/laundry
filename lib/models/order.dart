// lib/models/order.dart
class Order {
  String customerName;
  String serviceType;

  // Quantity
  double? weightKg;
  int? pieceCount;

  // Scheduling
  DateTime? pickupDateTime;
  DateTime? deliveryDateTime;

  // Instructions
  String? detergentPreference;
  String? waterTemperature;
  String? fragileNotes;

  // Extras
  bool fabricConditioner;
  bool stainRemoval;

  // Pricing
  double serviceFee;
  double extraFee;

  // Payment & status
  String status; // Ongoing / Ready / Completed
  String paymentMethod; // Cash on delivery / E wallet / Online banking
  bool isPaid;

  // Order & rider info
  String? orderNumber;
  String? riderName;
  String? riderContact;

  // Tracking timestamps (nullable)
  DateTime? pickupCompleteTime;
  DateTime? washingStartTime;
  DateTime? washingFinishTime;
  DateTime? actualDeliveryTime;

  // Live status updates
  List<String> statusUpdates;

  Order({
    required this.customerName,
    required this.serviceType,
    this.weightKg,
    this.pieceCount,
    this.pickupDateTime,
    this.deliveryDateTime,
    this.detergentPreference,
    this.waterTemperature,
    this.fragileNotes,
    this.fabricConditioner = false,
    this.stainRemoval = false,
    this.serviceFee = 0,
    this.extraFee = 0,
    this.status = 'Ongoing',
    this.paymentMethod = 'Cash on delivery',
    this.isPaid = false,
    this.orderNumber,
    this.riderName,
    this.riderContact,
    this.pickupCompleteTime,
    this.washingStartTime,
    this.washingFinishTime,
    this.actualDeliveryTime,
    List<String>? statusUpdates,
  }) : statusUpdates = statusUpdates ?? [];

  double get totalPrice => (serviceFee + extraFee);
}
