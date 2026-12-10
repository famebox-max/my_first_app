void main() {
  final prices = [300, 450, 600, 750, 1200];

  print(prices.where((p) => p > 500).toList());
  print(prices.map((p) => (p * 1.1).toStringAsFixed(1)).toList());
  print(prices.fold<int>(0, (sum, p) => sum + p));
}