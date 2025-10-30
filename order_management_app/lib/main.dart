import 'dart:io';
import 'models/order.dart';
import 'services/order_service.dart';

void main() async {
  final service = OrderService('data/order.json');

  print('--- Dart Order Management ---');

  // Read and display all orders
  final orders = await service.readOrders();
  print('\nCurrent Orders:');
  for (var order in orders) {
    print(order);
  }

  // Insert new order example
  final newOrder = Order(
    item: 'A1002',
    itemName: 'Iphone 17',
    price: 1800,
    currency: 'USD',
    quantity: 2,
  );
  await service.insertOrder(newOrder);
  print('\nInserted new order: ${newOrder.itemName}');

  // Search order example
  final searchResults = await service.searchOrder('Iphone 16');
  print('\nSearch results for "Iphone 16":');
  for (var order in searchResults) {
    print(order);
  }

  print('\n--- End of program ---');
}
