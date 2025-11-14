enum GroceryCategory {
  proteins,
  seafood,
  vegetables,
  fruits,
  carbs,
  canned,
  dairy,
  condiments,
  snacks,
  frozen,
  essentials;

  String get name => toString().split('.').last;
}

class GroceryItem {
  final String id;
  final String name;
  final String quantity;
  final GroceryCategory category;
  final String image;
  final bool isPurchased;
  final bool isCustom;
  final String? mealSource;

  GroceryItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
    required this.image,
    this.isPurchased = false,
    this.isCustom = false,
    this.mealSource,
  });

  GroceryItem copyWith({
    String? id,
    String? name,
    String? quantity,
    GroceryCategory? category,
    String? image,
    bool? isPurchased,
    bool? isCustom,
    String? mealSource,
  }) {
    return GroceryItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      category: category ?? this.category,
      image: image ?? this.image,
      isPurchased: isPurchased ?? this.isPurchased,
      isCustom: isCustom ?? this.isCustom,
      mealSource: mealSource ?? this.mealSource,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'category': category.name,
      'image': image,
      'isPurchased': isPurchased,
      'isCustom': isCustom,
      'mealSource': mealSource,
    };
  }

  factory GroceryItem.fromJson(Map<String, dynamic> json) {
    return GroceryItem(
      id: json['id'],
      name: json['name'],
      quantity: json['quantity'],
      category: GroceryCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => GroceryCategory.essentials,
      ),
      image: json['image'],
      isPurchased: json['isPurchased'] ?? false,
      isCustom: json['isCustom'] ?? false,
      mealSource: json['mealSource'],
    );
  }
}

class GroceryGenerationSettings {
  final bool autoGenerate;
  final String generationDay;
  final String? lastGenerated;

  GroceryGenerationSettings({
    required this.autoGenerate,
    required this.generationDay,
    this.lastGenerated,
  });

  GroceryGenerationSettings copyWith({
    bool? autoGenerate,
    String? generationDay,
    String? lastGenerated,
  }) {
    return GroceryGenerationSettings(
      autoGenerate: autoGenerate ?? this.autoGenerate,
      generationDay: generationDay ?? this.generationDay,
      lastGenerated: lastGenerated ?? this.lastGenerated,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'autoGenerate': autoGenerate,
      'generationDay': generationDay,
      'lastGenerated': lastGenerated,
    };
  }

  factory GroceryGenerationSettings.fromJson(Map<String, dynamic> json) {
    return GroceryGenerationSettings(
      autoGenerate: json['autoGenerate'] ?? true,
      generationDay: json['generationDay'] ?? 'sunday',
      lastGenerated: json['lastGenerated'],
    );
  }
}

class GroceryData {
  final List<GroceryItem> items;
  final GroceryGenerationSettings settings;

  GroceryData({
    required this.items,
    required this.settings,
  });

  GroceryData copyWith({
    List<GroceryItem>? items,
    GroceryGenerationSettings? settings,
  }) {
    return GroceryData(
      items: items ?? this.items,
      settings: settings ?? this.settings,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      'settings': settings.toJson(),
    };
  }

  factory GroceryData.fromJson(Map<String, dynamic> json) {
    return GroceryData(
      items: (json['items'] as List?)
              ?.map((item) => GroceryItem.fromJson(item))
              .toList() ??
          [],
      settings: GroceryGenerationSettings.fromJson(
        json['settings'] ?? {},
      ),
    );
  }
}

