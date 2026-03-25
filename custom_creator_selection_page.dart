import 'package:flutter/material.dart';
import 'package:artryon_thesis/models/design.dart';
import 'package:artryon_thesis/pages/custom_creator_page.dart';

class CustomCreatorSelectionPage extends StatelessWidget {
  const CustomCreatorSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const NeverScrollableScrollPhysics(),
        slivers: [
          // Pinned app bar with logo and centered title
          SliverAppBar(
            pinned: true,
            backgroundColor: Colors.white,
            centerTitle: true,
            toolbarHeight: 120, // enough space for logo + title
            title: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'lib/images/ZapateriaLogo.png',
                  height: 60,
                  errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 50),
                ),
                const Text(
                  'Co-Create',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          // Rest of the content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Choose a base design',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.73,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _DesignCard(
                  design: designs[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CustomCreatorPage(design: designs[index]),
                      ),
                    );
                  },
                ),
                childCount: designs.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),
        ],
      ),
    );
  }
}

class _DesignCard extends StatelessWidget {
  final Design design;
  final VoidCallback onTap;

  const _DesignCard({required this.design, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const double imageHeight = 160;

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: imageHeight,
              width: double.infinity,
              child: Image.asset(
                design.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.image, size: 50),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${design.name}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    design.price,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Design data
final List<Design> designs = [
  Design(
    id: 'leonor',
    name: 'Leonor',
    price: '₱9,800.00',
    imagePath: 'lib/images/leonor_thumb.png',
    description: 'Best-selling design with "Mok-mok" skin stitching technique.',
    styles: ['Ladies\''],
    sizes: ['6', '7', '8', '9', '10', '11', '12'],
    options: [
      CustomOption('Body', ['Black', 'White', 'Beige', 'Pink', 'Red', 'Tan', 'Powder Blue']),
      CustomOption('Back', ['Black', 'White', 'Beige', 'Pink', 'Red', 'Tan', 'Powder Blue']),
      CustomOption('Soles', ['Natural Leather Sole', 'Black Leather Sole']),
      CustomOption('Weave', ['Gold', 'Silver', 'Black', 'White']),
    ],
  ),
  Design(
    id: 'chelsea',
    name: 'Classic Chelsea',
    price: '₱14,000.00',
    imagePath: 'lib/images/chelsea_thumb.png',
    description: 'Timeless Chelsea boot with elastic side panels.',
    styles: ['Men\'s', 'Women\'s'],
    sizes: ['6', '7', '8', '9', '10', '11', '12'],
    options: [
      CustomOption('Body', ['Black', 'White', 'Beige', 'Burgundy', 'Blue', 'Green']),
      CustomOption('Piping', ['Black', 'White', 'Beige', 'Burgundy', 'Blue', 'Green']),
      CustomOption('Garter', ['Black', 'Tan', 'Brown']),
      CustomOption('Soles', ['Black Low Heels', 'Brown Low Heels', 'Natural Low Heels', 'Black Boot Soles', 'Natural Expanded Soles']),
    ],
  ),
  Design(
    id: 'yakap',
    name: 'Yakap',
    price: 'From ₱3,500.00',
    imagePath: 'lib/images/yakap_thumb.png',
    description: 'Embrace comfort with this slip-on style.',
    styles: ['Men\'s', 'Women\'s'],
    sizes: ['6', '7', '8', '9', '10', '11', '12'],
    options: [
      CustomOption('Main Body', ['Black', 'White', 'Tan', 'Burgundy', 'Beige', 'Blue', 'Green']),
      CustomOption('Heel Part', ['Black', 'White', 'Tan', 'Burgundy', 'Beige', 'Blue', 'Green']),
      CustomOption('Soles', ['Gum Sole', 'Black']),
    ],
  ),
  Design(
    id: 'mj',
    name: 'Classic MJ',
    price: 'From ₱6,700.00',
    imagePath: 'lib/images/mj_thumb.png',
    description: 'Mary Jane style with adjustable strap.',
    styles: ['Men\'s', 'Women\'s'],
    sizes: ['6', '7', '8', '9', '10', '11', '12'],
    options: [
      CustomOption('Body', ['Black', 'White', 'Tan', 'Chestnut', 'Powder Blue']),
      CustomOption('Toe Cap', ['Black', 'White', 'Tan', 'Chestnut', 'Powder Blue']),
      CustomOption('Soles', ['Natural Low Heels', 'Black Low Heels', 'Boot Soles']),
      CustomOption('Buckles', ['Gold', 'Silver']),
    ],
  ),
];