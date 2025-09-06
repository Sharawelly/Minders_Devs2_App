import '../../data/models/medicine.dart';

String getMedicineTypeText(MedicineType type) {
  switch (type) {
    case MedicineType.tablet:
      return 'tablet';
    case MedicineType.capsule:
      return 'capsule';
    case MedicineType.liquid:
      return 'ml';
    case MedicineType.injection:
      return 'injection';
    case MedicineType.topical:
      return 'application';
  }
}

String getDaysText(List<String> days) {
  if (days.length == 1 && days.first.toLowerCase() == 'daily') {
    return 'Daily';
  }
  return days.join(' • ');
}
