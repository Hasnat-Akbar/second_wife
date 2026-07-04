class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final bool isSpicy;
  final bool isChefSpecial;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isSpicy = false,
    this.isChefSpecial = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'description': description,
        'price': price,
        'imageUrl': imageUrl,
        'category': category,
        'isSpicy': isSpicy,
        'isChefSpecial': isChefSpecial,
      };

  factory Product.fromMap(Map<String, dynamic> map) => Product(
        id: map['id'],
        name: map['name'],
        description: map['description'],
        price: map['price']?.toDouble() ?? 0.0,
        imageUrl: map['imageUrl'],
        category: map['category'],
        isSpicy: map['isSpicy'] ?? false,
        isChefSpecial: map['isChefSpecial'] ?? false,
      );
}

class CartItem {
  final Product product;
  int quantity;
  String? specialInstructions;

  CartItem(
      {required this.product, this.quantity = 1, this.specialInstructions});

  Map<String, dynamic> toMap() => {
        'product': product.toMap(),
        'quantity': quantity,
        'specialInstructions': specialInstructions,
      };

  factory CartItem.fromMap(Map<String, dynamic> map) => CartItem(
        product: Product.fromMap(map['product']),
        quantity: map['quantity'],
        specialInstructions: map['specialInstructions'],
      );
}
