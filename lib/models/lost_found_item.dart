class LostFoundItem {
  final String name;
  final String description;
  final String location;
  final String date;
  final String status;
  final String category;
  final String imageUrl;
  final String registeredBy;
  final String priority;
  final bool isFavorite;
  final bool isResolved;

  LostFoundItem({
    required this.name,
    required this.description,
    required this.location,
    required this.date,
    required this.status,
    required this.category,
    required this.imageUrl,
    required this.registeredBy,
    required this.priority,
    required this.isFavorite,
    required this.isResolved,
  });

  LostFoundItem copyWith({
    String? name,
    String? description,
    String? location,
    String? date,
    String? status,
    String? category,
    String? imageUrl,
    String? registeredBy,
    String? priority,
    bool? isFavorite,
    bool? isResolved,
  }) {
    return LostFoundItem(
      name: name ?? this.name,
      description: description ?? this.description,
      location: location ?? this.location,
      date: date ?? this.date,
      status: status ?? this.status,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      registeredBy: registeredBy ?? this.registeredBy,
      priority: priority ?? this.priority,
      isFavorite: isFavorite ?? this.isFavorite,
      isResolved: isResolved ?? this.isResolved,
    );
  }
}