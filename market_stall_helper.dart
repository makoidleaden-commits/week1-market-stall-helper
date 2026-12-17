const int pricePerKg = 250;

void printStallCard({
  required String owner,
  required String stall,
  required String town,
  String phone = 'Not available',
}) {
  print('==============================');
  print('Stall: $stall');
  print('Owner: $owner');
  print('Town:  $town');
  print('Phone: $phone');
  print('==============================');
}

int calculateTotal(int kg, int pricePerKg) {
  return kg * pricePerKg;
}

int applyDiscount(int total, int kg) {
  if (kg >= 10) {
    return total * 90 ~/ 100;
  }
  return total;
}

String marketAdvice(int total) {
  if (total >= 3000) {
    return 'Great day!';
  } else if (total >= 1500) {
    return 'Fair day.';
  }
  return 'Slow day. Try the evening crowd.';
}

void main() {
  printStallCard(owner: 'Ekai', stall: 'Tilapia Stall', town: 'Kalokol');

  print('\nPrice list');
  for (int kg = 1; kg <= 12; kg++) {
    int total = calculateTotal(kg, pricePerKg);
    print('$kg kg: KES ${applyDiscount(total, kg)}');
  }

  int kgSold = 14;
  int sales = applyDiscount(calculateTotal(kgSold, pricePerKg), kgSold);
  print('\nToday: $kgSold kg = KES $sales');
  print(marketAdvice(sales));

  const int panelCost = 12000;
  const int weeklySaving = 1500;
  int saved = 0;
  int weeks = 0;
  while (saved < panelCost) {
    saved += weeklySaving;
    weeks++;
  }
  print('\nWeeks to buy the solar panel: $weeks');
}