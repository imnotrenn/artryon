import 'package:artryon_thesis/models/shoe_model.dart';

class ShoeData {
  static List<Shoe> getShoes() {
    return [
      // Sizes not used yet
      Shoe(
        id: '1',
        name: 'Loafers',
        inStock: true,
        price: 149.99,
        imageUrl: 'lib/images/Loafers.png',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
        sizes: ['7', '8', '9', '10', '11', '12'],
      ),
      Shoe(
        id: '2',
        name: 'Mister',
        inStock: false,
        price: 179.99,
        imageUrl: 'lib/images/Mister.png',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
        sizes: ['7', '8', '9', '10', '11', '12'],
      ),
      Shoe(
        id: '3',
        name: 'Rio',
        inStock: true,
        price: 199.99,
        imageUrl: 'lib/images/Rio.png',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
        sizes: ['7', '8', '9', '10', '11', '12'],
      ),
      Shoe(
        id: '4',
        name: 'Scallop Heels',
        inStock: true,
        price: 174.99,
        imageUrl: 'lib/images/Scallop_Heels.png',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.',
        sizes: ['7', '8', '9', '10', '11', '12'],
      ),
    ];
  }
}