import 'package:flutter/material.dart';
import 'package:artryon_thesis/models/design.dart';

class CustomCreatorPage extends StatefulWidget {
  final Design design;

  const CustomCreatorPage({super.key, required this.design});

  @override
  State<CustomCreatorPage> createState() => _CustomCreatorPageState();
}

class _CustomCreatorPageState extends State<CustomCreatorPage> {
  // Selected values
  late String selectedStyle;
  late String selectedSize;
  late Map<String, String> selectedOptions;

  @override
  void initState() {
    super.initState();
    // Default selections
    selectedStyle = widget.design.styles.first;
    selectedSize = widget.design.sizes.first;
    selectedOptions = {};
    for (var opt in widget.design.options) {
      selectedOptions[opt.name] = opt.choices.first;
    }
  }

  // Helper to get a rough color swatch for text names (can be extended)
  Color getColorFromName(String name) {
    final lower = name.toLowerCase();
    if (lower.contains('black')) return Colors.black;
    if (lower.contains('white')) return Colors.white;
    if (lower.contains('beige')) return const Color(0xFFF5F5DC);
    if (lower.contains('pink')) return Colors.pink;
    if (lower.contains('red')) return Colors.red;
    if (lower.contains('tan')) return const Color(0xFFD2B48C);
    if (lower.contains('powder blue')) return const Color(0xFFB0E0E6);
    if (lower.contains('brown')) return const Color(0xFF8B4513);
    if (lower.contains('burgundy')) return const Color(0xFF800020);
    if (lower.contains('blue')) return Colors.blue;
    if (lower.contains('green')) return Colors.green;
    if (lower.contains('gold')) return const Color(0xFFFFD700);
    if (lower.contains('silver')) return const Color(0xFFC0C0C0);
    if (lower.contains('gum')) return const Color(0xFFE0B07F);
    return Colors.grey;
  }

  void _submitRequest() {
    // Build summary for snackbar
    final summary = StringBuffer();
    summary.writeln('${widget.design.name}');
    summary.writeln('Style: $selectedStyle');
    summary.writeln('Size: $selectedSize');
    selectedOptions.forEach((key, value) {
      summary.writeln('$key: $value');
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(summary.toString()),
        duration: const Duration(seconds: 4),
      ),
    );
    // Here you would send the data to your backend / Firestore
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                widget.design.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.image, size: 80),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and price
                  Text(
                    widget.design.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.design.price,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.design.description,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Lead time: 4-6 weeks upon purchase',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Style selection (if more than one)
                  if (widget.design.styles.length > 1) ...[
                    const Text(
                      'Style',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 16,
                      children: widget.design.styles.map((style) {
                        final isSelected = selectedStyle == style;
                        return ChoiceChip(
                          label: Text(style),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                selectedStyle = style;
                              });
                            }
                          },
                          selectedColor: Colors.black,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Size selection
                  const Text(
                    'Size',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 16,
                    children: widget.design.sizes.map((size) {
                      final isSelected = selectedSize == size;
                      return ChoiceChip(
                        label: Text(size),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              selectedSize = size;
                            });
                          }
                        },
                        selectedColor: Colors.black,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  // Dynamic options
                  ...widget.design.options.map((opt) {
                    final currentValue = selectedOptions[opt.name]!;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          opt.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        // If the option contains color names, show swatches; otherwise chips
                        _buildOptionWidget(opt, currentValue),
                        const SizedBox(height: 24),
                      ],
                    );
                  }),

                  // Submit button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _submitRequest,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Submit Co-Create Request',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionWidget(CustomOption opt, String currentValue) {
    // Check if any choice looks like a color (simple heuristic)
    final isColorOption = opt.choices.any((c) =>
        c.toLowerCase().contains('black') ||
        c.toLowerCase().contains('white') ||
        c.toLowerCase().contains('beige') ||
        c.toLowerCase().contains('pink') ||
        c.toLowerCase().contains('red') ||
        c.toLowerCase().contains('tan') ||
        c.toLowerCase().contains('blue') ||
        c.toLowerCase().contains('green') ||
        c.toLowerCase().contains('gold') ||
        c.toLowerCase().contains('silver') ||
        c.toLowerCase().contains('brown') ||
        c.toLowerCase().contains('burgundy'));

    if (isColorOption) {
      // Color swatches
      return Wrap(
        spacing: 16,
        runSpacing: 12,
        children: opt.choices.map((choice) {
          final isSelected = currentValue == choice;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedOptions[opt.name] = choice;
              });
            },
            child: Column(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: getColorFromName(choice),
                    border: Border.all(
                      color: isSelected ? Colors.black : Colors.grey,
                      width: isSelected ? 3 : 1,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  choice,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      );
    } else {
      // Regular choice chips
      return Wrap(
        spacing: 16,
        children: opt.choices.map((choice) {
          final isSelected = currentValue == choice;
          return ChoiceChip(
            label: Text(choice),
            selected: isSelected,
            onSelected: (selected) {
              if (selected) {
                setState(() {
                  selectedOptions[opt.name] = choice;
                });
              }
            },
            selectedColor: Colors.black,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
            ),
          );
        }).toList(),
      );
    }
  }
}