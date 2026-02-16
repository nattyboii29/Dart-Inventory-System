import 'dart:io';

class Product {
  String name;
  double price;
  int stock;

  Product(this.name, this.price, this.stock);

  bool sell(int quantity) {
    if (quantity <= stock) {
      stock -= quantity;
      return true;
    } else {
      return false;
    }
  }

  @override
  String toString() {
    return 'Product{name: $name, price: $price, stock: $stock}';
  }

}
void main() {
  List<Product> inventory = [];

  int choice = 0;
  while (choice != 4) {
    print('===========================');
    print('      INVENTORY SYSTEM     ');
    print('===========================');
    print('1.      Add Product        ');
    print('2.    Display Products     ');
    print('3.      Sell Product       ');
    print('4.          Exit           ');
    print('===========================');
    stdout.write('Choose Option: ');

    choice = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    switch (choice){
      case 1:
      addProduct(products);
      break;

      case 2:
      displayProducts(products);
      break;

      case 3:
      sellProducts(products);
      break;

      case 4:
      print('Exiting System...');
      break;

      default:
      print('Invalid Option!');
    }
  }
}

void addProduct(List<Product> products){
  stdout.write('Enter product name: ');
  String name = stdin.readLineSync() ?? '';

  stdout.write('Enter price: ');
  double price = double.tryParse(stdin.readLineSync() ?? '') ?? 0.0;

  stdout.write('Enter stock quantity: ');
  int stock = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  products.add(Product(name, price, stock));
  print('Product added successfully.');
}

void displayProduct(List<Product> products){
  if (products.isEmpty){
    print('No products available!');
    return;
  }

  print('\n===========================');
}