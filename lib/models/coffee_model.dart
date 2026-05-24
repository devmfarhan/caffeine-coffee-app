class CoffeeModel {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double price;
  final String description;
  final double rating;
  final int reviews;

  const CoffeeModel({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.rating,
    required this.reviews,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'category': category,
    'imageUrl': imageUrl,
    'price': price,
    'description': description,
    'rating': rating,
    'reviews': reviews,
  };
}