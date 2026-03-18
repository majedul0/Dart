import 'dart:math';

abstract class Product {
  String name;
  double basePrice;
  int stockQuantity;
  
  Product({
    required this.name,
    required this.basePrice,
    required this.stockQuantity,
  });
  
  double calculateFinalPrice();
  
  void updateStock(int quantity) {
    stockQuantity += quantity;
    if (stockQuantity < 0) stockQuantity = 0;
  }
}

class ElectronicsProduct extends Product {
  int warrantyYears;
  
  ElectronicsProduct({
    required String name,
    required double basePrice,
    required int stockQuantity,
    required this.warrantyYears,
  }) : super(
    name: name,
    basePrice: basePrice,
    stockQuantity: stockQuantity,
  );
  
  @override
  double calculateFinalPrice() {
    return basePrice + (warrantyYears * 50);
  }
  
  String getWarrantyInfo() {
    return '$name - Warranty: $warrantyYears years (Cost: \$${warrantyYears * 50})';
  }
}

class ClothingProduct extends Product {
  String size;
  String brand;
  
  ClothingProduct({
    required String name,
    required double basePrice,
    required int stockQuantity,
    required this.size,
    required this.brand,
  }) : super(
    name: name,
    basePrice: basePrice,
    stockQuantity: stockQuantity,
  );
  
  @override
  double calculateFinalPrice() {
    double discount = brand == 'Premium' ? 0.30 : 0.10;
    return basePrice + (basePrice * discount);
  }
  
  String getSizeInfo() {
    return '$name - Size: $size, Brand: $brand';
  }
}

class FoodProduct extends Product {
  DateTime expiryDate;
  bool isOrganic;
  
  FoodProduct({
    required String name,
    required double basePrice,
    required int stockQuantity,
    required this.expiryDate,
    required this.isOrganic,
  }) : super(
    name: name,
    basePrice: basePrice,
    stockQuantity: stockQuantity,
  );
  
  @override
  double calculateFinalPrice() {
    double price = basePrice;
    
    if (isOrganic) {
      price = price * 1.20;
    }
    
    int daysUntilExpiry = expiryDate.difference(DateTime.now()).inDays;
    if (daysUntilExpiry <= 3 && daysUntilExpiry > 0) {
      price = price * 0.85;
    }
    
    return price;
  }
  
  int checkExpiry() {
    return expiryDate.difference(DateTime.now()).inDays;
  }
}

class ShoppingCart {
  List<Product> products = [];
  String customerName;
  
  ShoppingCart({required this.customerName});
  
  void addProduct(Product product, int quantity) {
    for (int i = 0; i < quantity; i++) {
      products.add(product);
    }
    print('Added $quantity ${product.name}(s) to cart');
  }
  
  void removeProduct(String productName) {
    products.removeWhere((p) => p.name == productName);
    print('Removed $productName from cart');
  }
  
  double calculateTotal() {
    return products.fold(0.0, (sum, product) => sum + product.calculateFinalPrice());
  }
  
  void displayCart() {
    print('\n' + '=' * 60);
    print('SHOPPING CART - Customer: $customerName');
    print('=' * 60);
    
    if (products.isEmpty) {
      print('Cart is empty');
      return;
    }
    
    for (var product in products) {
      if (product is ElectronicsProduct) {
        print('📱 ${product.getWarrantyInfo()}');
        print('   Base Price: \$${product.basePrice} → Final Price: \$${product.calculateFinalPrice().toStringAsFixed(2)}');
      } else if (product is ClothingProduct) {
        print('👕 ${product.getSizeInfo()}');
        print('   Base Price: \$${product.basePrice} → Final Price: \$${product.calculateFinalPrice().toStringAsFixed(2)}');
      } else if (product is FoodProduct) {
        int daysLeft = product.checkExpiry();
        print('🍎 ${product.name} (${product.isOrganic ? 'Organic' : 'Regular'})');
        print('   Expires in: $daysLeft days');
        print('   Base Price: \$${product.basePrice} → Final Price: \$${product.calculateFinalPrice().toStringAsFixed(2)}');
      }
      print('');
    }
  }
  
  double applyDiscount(double percentage) {
    double total = calculateTotal();
    double discount = total * (percentage / 100);
    return total - discount;
  }
}

void main() {
  print('=' * 60);
  print('Question 2: The E-Commerce Shopping Cart');
  print('=' * 60);
  
  final laptop = ElectronicsProduct(
    name: 'Laptop',
    basePrice: 999.99,
    stockQuantity: 5,
    warrantyYears: 2,
  );
  
  final tshirt = ClothingProduct(
    name: 'T-Shirt',
    basePrice: 29.99,
    stockQuantity: 20,
    size: 'M',
    brand: 'Premium',
  );
  
  final normalShirt = ClothingProduct(
    name: 'Casual Shirt',
    basePrice: 19.99,
    stockQuantity: 30,
    size: 'L',
    brand: 'Standard',
  );
  
  final apples = FoodProduct(
    name: 'Organic Apples',
    basePrice: 5.99,
    stockQuantity: 50,
    expiryDate: DateTime.now().add(Duration(days: 2)),
    isOrganic: true,
  );
  
  final bread = FoodProduct(
    name: 'Whole Wheat Bread',
    basePrice: 3.99,
    stockQuantity: 25,
    expiryDate: DateTime.now().add(Duration(days: 7)),
    isOrganic: false,
  );
  
  // Create shopping cart and add products
  ShoppingCart cart = ShoppingCart(customerName: 'John Doe');
  
  cart.addProduct(laptop, 1);
  cart.addProduct(tshirt, 2);
  cart.addProduct(normalShirt, 1);
  cart.addProduct(apples, 3);
  cart.addProduct(bread, 2);
  
  cart.displayCart();
  
  print('=' * 60);
  print('BILLING SUMMARY');
  print('=' * 60);
  double subtotal = cart.calculateTotal();
  print('Subtotal: \$${subtotal.toStringAsFixed(2)}');
  
  double discountedTotal = cart.applyDiscount(10);
  double discount = subtotal - discountedTotal;
  print('Discount (10%): -\$${discount.toStringAsFixed(2)}');
  print('Final Total: \$${discountedTotal.toStringAsFixed(2)}');
  print('=' * 60);
  
  print('\nDemonstrating Polymorphism:');
  print('All products stored in same list, different calculateFinalPrice() results:');
  for (int i = 0; i < cart.products.length; i++) {
    Product p = cart.products[i];
    print('${i + 1}. ${p.name}: \$${p.calculateFinalPrice().toStringAsFixed(2)}');
  }
}
