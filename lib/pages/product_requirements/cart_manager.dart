
import 'package:flutter/cupertino.dart';

class CartItem {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.quantity = 1
  });
}

class CartManager with ChangeNotifier {

  final Map<String, CartItem> items = {};

  List<CartItem> get item => items.values.toList();

  int get itemCount => items.length;

  void addItem(String id,String name,double  price, String imageUrl){
    if(items.containsKey(id)){
      items.update(id, (existingItem){
        existingItem.quantity += 1;
        return existingItem;
      });
    }
    else{
      items.putIfAbsent(id, () => CartItem(
          id: id,
          name: name,
          price: price,
          imageUrl: imageUrl,
          quantity: 1
      ));
    }
    notifyListeners();
  }

  void updateQuantity(String id, int change){
    if(!items.containsKey(id)) return;

    items.update(id, (item) {
      item.quantity += change;
      return item;
    });

    if(items[id]!.quantity <= 0){
      items.remove(id);
    }
    notifyListeners();
  }

  double get subtotal => items.values.fold(
      0.0, (sum, item) => sum + (item.price * item.quantity));
}

final cartManager = CartManager();