import 'dart:async';

Future<String> processCheckout() async {
  print("processing payment....");
  String msg = await Future.delayed(Duration(seconds: 10), () {
    return "processed";
  });
  return msg;
}

Future<String> updateInventory() async {
  print("updating inventory....");
  String msg = await Future.delayed(Duration(seconds: 5), () {
    return "updated";
  });
  return msg;
}

Future<String> generateRecipt() async {
  print("generating receipt....");
  String msg = await Future.delayed(Duration(seconds: 15), () {
    return "generated";
  });
  return msg;
}

void main() async {
  print("Checkout started");

  Future<String> future = processCheckout();
  Future<String> future1 = updateInventory();
  Future<String> future2 = generateRecipt();

  List<String> results = await Future.wait([future, future1, future2]);
  for (String result in results) {
    print(result);
  }

  print("checkout completed");
}

