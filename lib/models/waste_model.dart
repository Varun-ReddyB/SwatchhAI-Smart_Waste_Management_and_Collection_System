class WasteModel {
  final String type;
  final String bin;
  final String instructions;

  WasteModel({
    required this.type,
    required this.bin,
    required this.instructions,
  });

  factory WasteModel.fromType(String type) {
    switch (type) {
      case "Wet":
        return WasteModel(
          type: "Wet Waste",
          bin: "Green Bin",
          instructions:
              "Biodegradable waste. Compost if possible.",
        );
      case "Dry":
        return WasteModel(
          type: "Dry Waste",
          bin: "Blue Bin",
          instructions:
              "Recyclable waste. Clean before disposal.",
        );
      case "Hazardous":
        return WasteModel(
          type: "Hazardous Waste",
          bin: "Red Bin",
          instructions:
              "Dispose at authorized collection centers.",
        );
      default:
        return WasteModel(
          type: "Unknown",
          bin: "Unknown",
          instructions: "Manual verification required.",
        );
    }
  }
}
