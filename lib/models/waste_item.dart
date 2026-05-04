import 'bin_type.dart';

class WasteItem {
  const WasteItem({
    required this.name,
    required this.imagePath,
    required this.correctBinType,
    required this.educationalFact,
  });

  final String name;
  final String imagePath;
  final BinType correctBinType;
  final String educationalFact;
}
