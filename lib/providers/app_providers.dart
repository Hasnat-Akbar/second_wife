import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../services/storage_service.dart';

class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];
  final double deliveryFee = 5.00;

  List<CartItem> get items => _items;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal =>
      _items.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  double get grandTotal => _items.isEmpty ? 0 : subtotal + deliveryFee;

  CartProvider() {
    _loadCart();
  }

  void addToCart(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    _saveCart();
    notifyListeners();
  }

  void updateQuantity(String productId, int delta) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      _items[index].quantity += delta;
      if (_items[index].quantity <= 0) _items.removeAt(index);
      _saveCart();
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    _saveCart();
    notifyListeners();
  }

  void _saveCart() {
    final String data = jsonEncode(_items.map((e) => e.toMap()).toList());
    StorageService.prefs.setString('cart_data', data);
  }

  void _loadCart() {
    final String? data = StorageService.prefs.getString('cart_data');
    if (data != null) {
      final List<dynamic> decoded = jsonDecode(data);
      _items = decoded.map((e) => CartItem.fromMap(e)).toList();
      notifyListeners();
    }
  }
}

class MenuProvider extends ChangeNotifier {
  // Simulating local JSON data load
  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Signature Tomahawk',
      description:
          '40oz bone-in ribeye, dry-aged for 28 days, reverse seared over mesquite charcoal.',
      price: 85.00,
      imageUrl:
          'https://images.unsplash.com/photo-1594041680534-e8c8cdebd659?q=80&w=800',
      category: 'Steaks',
      isChefSpecial: true,
    ),
    Product(
      id: '2',
      name: 'Peshawari Chicken Tikka',
      description:
          'Succulent chicken chunks marinated in traditional spices and yogurt, slow-cooked over glowing embers.',
      price: 28.00,
      imageUrl:
          'https://images.unsplash.com/photo-1599487405270-864b05374823?q=80&w=800',
      category: 'BBQ',
      isSpicy: true,
    ),
    Product(
      id: '3',
      name: 'Charred Seafood Platter',
      description:
          'Jumbo tiger prawns, diver scallops, and calamari lightly grilled with garlic herb butter.',
      price: 65.00,
      imageUrl:
          'https://images.unsplash.com/photo-1565557623262-b51c2513a641?q=80&w=800',
      category: 'Seafood',
    ),
  ];

  List<Product> get products => _products;
  List<String> get categories =>
      ['All', 'BBQ', 'Steaks', 'Continental', 'Seafood'];
}
