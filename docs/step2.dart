String? findTown(String code) {
  if (code == 'YDE') return 'Yaoundé';
  if (code == 'DLA') return 'Douala';
  return null;
}

void main() {
  print(findTown('YDE') ?? 'unknown');
  print(findTown('XXX') ?? 'unknown');
}