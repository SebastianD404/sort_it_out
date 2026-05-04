enum BinType {
  biodegradable,
  recyclable,
  residual,
  hazardous,
}

extension BinTypeX on BinType {
  String get label {
    switch (this) {
      case BinType.biodegradable:
        return 'Biodegradable';
      case BinType.recyclable:
        return 'Recyclable';
      case BinType.residual:
        return 'Residual';
      case BinType.hazardous:
        return 'Hazardous';
    }
  }
}
