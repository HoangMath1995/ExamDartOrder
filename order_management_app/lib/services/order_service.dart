import 'dart:convert';
import 'dart:io';
import '../models/order.dart';

class OrderService {
  final String filePath;

  OrderService(this.filePath);

  /// Read orders from JSON file
  Future<List<Order>> readOrders() async {
    final file = File(filePath);
    if (!await file.exists()) {
      await file.writeAsString('[]');
    }

    final contents = await file.readAsString();
    final List<dynamic> jsonData = jsonDecode(contents);
    return jsonData.map((e) => Order.fromJson(e)).toList();
  }

  /// Write orders to JSON file
  Future<void> writeOrders(List<Order> orders) async {
    final file = File(filePath);
    final jsonData = jsonEncode(orders.map((e) => e.toJson()).toList());
    await file.writeAsString(jsonData, flush: true);
  }

  /// Add a new order
  Future<void> insertOrder(Order order) async {
    final orders = await readOrders();
    orders.add(order);
    await writeOrders(orders);
  }

  /// Search order by ItemName
  Future<List<Order>> searchOrder(String keyword) async {
    final orders = await readOrders();
    return orders
        .where((o) =>
        o.itemName.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }
}
