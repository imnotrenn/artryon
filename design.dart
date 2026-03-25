class CustomOption {
  final String name;
  final List<String> choices;

  CustomOption(this.name, this.choices);
}

class Design {
  final String id;
  final String name;
  final String price;
  final String imagePath;
  final String description;
  final List<String> styles;          // e.g., ['Men\'s', 'Women\'s']
  final List<String> sizes;           // e.g., ['6', '7', '8', ...]
  final List<CustomOption> options;   // dynamic categories

  Design({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    required this.description,
    required this.styles,
    required this.sizes,
    required this.options,
  });
}