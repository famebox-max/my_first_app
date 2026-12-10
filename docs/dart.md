# Dart exercises (Lab 2, steps 1-4)

## Step 1: price() with named parameters
```dart
double price({required double unit, required int quantity, double discount = 0}) {
  return unit * quantity * (1 - discount);
}

void main() {
  print(price(unit: 500, quantity: 3));
  print(price(unit: 500, quantity: 3, discount: 0.1));
  print(price(quantity: 10, unit: 250.5, discount: 0.25));
}
```
Output:
```
1500.0
1350.0
1878.75
```
Explanation: unit and quantity are required named parameters, so the caller must give them, in any order. discount has a default of 0, so the first call uses no discount.

## Step 2: findTown() and null safety
```dart
String? findTown(String code) {
  if (code == 'YDE') return 'Yaoundé';
  if (code == 'DLA') return 'Douala';
  return null;
}

void main() {
  print(findTown('YDE') ?? 'unknown');
  print(findTown('XXX') ?? 'unknown');
}
```
Output:
```
Yaoundé
unknown
```
Explanation: The `?` in `String?` means the function can return null. The `??` operator gives the text "unknown" when the result is null, so the program cannot crash.

## Step 3: where, map and fold
```dart
void main() {
  final prices = [300, 450, 600, 750, 1200];

  print(prices.where((p) => p > 500).toList());
  print(prices.map((p) => (p * 1.1).toStringAsFixed(1)).toList());
  print(prices.fold<int>(0, (sum, p) => sum + p));
}
```
Output:
```
[600, 750, 1200]
[330.0, 495.0, 660.0, 825.0, 1320.0]
3300
```
Explanation: where keeps only the prices above 500. map changes each price into a price plus 10 percent. fold adds all the prices into one total.

## Step 4: Product class and async function
```dart
class Product {
  final String name;
  final int price;
  const Product(this.name, this.price);

  bool get isFree => price == 0;
  String describe() => '$name: $price XAF';
}

Future<String> fetchGreeting() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Hello from the server';
}

Future<void> main() async {
  const rice = Product('Rice', 750);
  print(rice.describe());
  print(rice.isFree);

  print('Waiting...');
  final text = await fetchGreeting();
  print(text);
}
```
Output:
```
Rice: 750 XAF
false
Waiting...
Hello from the server
```
Explanation: Product has a const constructor, a getter (isFree, used without parentheses) and a method (describe). fetchGreeting is async: await pauses only this function for one second while the rest of the app keeps running.