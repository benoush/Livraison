import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/store.dart';
import '../models/product.dart';

class MockData {
  static List<Category> getCategories() {
    return [
      Category(
        id: 'epicerie',
        name: 'Épicerie',
        icon: '🛒',
        color: Colors.green,
      ),
      Category(
        id: 'restaurant',
        name: 'Restaurant',
        icon: '🍽️',
        color: Colors.orange,
      ),
    ];
  }

  static Map<String, List<Store>> stores = {
    'epicerie': [
      Store(
        id: 1,
        name: 'Supermarché du Coin',
        rating: 4.5,
        deliveryTime: '20-30 min',
        deliveryFee: 500,
        image: '🏪',
      ),
      Store(
        id: 2,
        name: 'Marché Frais',
        rating: 4.8,
        deliveryTime: '15-25 min',
        deliveryFee: 300,
        image: '🌽',
      ),
      Store(
        id: 3,
        name: 'Épicerie Express',
        rating: 4.3,
        deliveryTime: '25-35 min',
        deliveryFee: 400,
        image: '🛍️',
      ),
    ],
    'restaurant': [
      Store(
        id: 4,
        name: 'Chez Maman',
        rating: 4.7,
        deliveryTime: '30-40 min',
        deliveryFee: 500,
        image: '🍲',
      ),
      Store(
        id: 5,
        name: 'Pizza Délice',
        rating: 4.6,
        deliveryTime: '25-35 min',
        deliveryFee: 600,
        image: '🍕',
      ),
      Store(
        id: 6,
        name: 'Burger King Local',
        rating: 4.4,
        deliveryTime: '20-30 min',
        deliveryFee: 450,
        image: '🍔',
      ),
    ],
  };

  static Map<int, List<Product>> products = {
    1: [
      Product(id: 101, name: 'Riz (1kg)', price: 1500, image: '🍚'),
      Product(id: 102, name: 'Huile (1L)', price: 2000, image: '🛢️'),
      Product(id: 103, name: 'Tomates (500g)', price: 500, image: '🍅'),
      Product(id: 104, name: 'Oignons (500g)', price: 300, image: '🧅'),
    ],
    2: [
      Product(id: 201, name: 'Bananes plantain', price: 800, image: '🍌'),
      Product(id: 202, name: 'Poisson frais', price: 3500, image: '🐟'),
      Product(id: 203, name: 'Légumes mixtes', price: 1200, image: '🥗'),
    ],
    3: [
      Product(id: 301, name: 'Pain', price: 250, image: '🍞'),
      Product(id: 302, name: 'Œufs (12)', price: 1800, image: '🥚'),
      Product(id: 303, name: 'Lait (1L)', price: 1000, image: '🥛'),
    ],
    4: [
      Product(id: 401, name: 'Attiéké Poisson', price: 2500, image: '🍽️'),
      Product(id: 402, name: 'Riz Sauce', price: 2000, image: '🍛'),
      Product(id: 403, name: 'Poulet Braisé', price: 3500, image: '🍗'),
    ],
    5: [
      Product(id: 501, name: 'Pizza Margherita', price: 4500, image: '🍕'),
      Product(id: 502, name: 'Pizza 4 Fromages', price: 5500, image: '🍕'),
      Product(id: 503, name: 'Calzone', price: 4000, image: '🥙'),
    ],
    6: [
      Product(id: 601, name: 'Burger Classique', price: 3000, image: '🍔'),
      Product(id: 602, name: 'Burger Deluxe', price: 4000, image: '🍔'),
      Product(id: 603, name: 'Frites', price: 1000, image: '🍟'),
    ],
  };
}