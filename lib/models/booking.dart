import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class Booking extends HiveObject {
  @HiveField(0)
  String senderName;

  @HiveField(1)
  String senderPhone;

  @HiveField(2)
  String senderAddress;

  @HiveField(3)
  String receiverName;

  @HiveField(4)
  String receiverPhone;

  @HiveField(5)
  String receiverAddress;

  @HiveField(6)
  double weight;

  @HiveField(7)
  DateTime pickupDateTime;

  @HiveField(8)
  double price;

  @HiveField(9)
  String trackingNumber;

  @HiveField(10)
  DateTime createdAt;

  Booking({
    required this.senderName,
    required this.senderPhone,
    required this.senderAddress,
    required this.receiverName,
    required this.receiverPhone,
    required this.receiverAddress,
    required this.weight,
    required this.pickupDateTime,
    required this.price,
    required this.trackingNumber,
    required this.createdAt,
  });
}

class BookingAdapter extends TypeAdapter<Booking> {
  @override
  final int typeId = 0;

  @override
  Booking read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Booking(
      senderName: fields[0] as String,
      senderPhone: fields[1] as String,
      senderAddress: fields[2] as String,
      receiverName: fields[3] as String,
      receiverPhone: fields[4] as String,
      receiverAddress: fields[5] as String,
      weight: fields[6] as double,
      pickupDateTime: fields[7] as DateTime,
      price: fields[8] as double,
      trackingNumber: fields[9] as String,
      createdAt: fields[10] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Booking obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.senderName)
      ..writeByte(1)
      ..write(obj.senderPhone)
      ..writeByte(2)
      ..write(obj.senderAddress)
      ..writeByte(3)
      ..write(obj.receiverName)
      ..writeByte(4)
      ..write(obj.receiverPhone)
      ..writeByte(5)
      ..write(obj.receiverAddress)
      ..writeByte(6)
      ..write(obj.weight)
      ..writeByte(7)
      ..write(obj.pickupDateTime)
      ..writeByte(8)
      ..write(obj.price)
      ..writeByte(9)
      ..write(obj.trackingNumber)
      ..writeByte(10)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookingAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
