import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

class OfferSection extends StatelessWidget {
  const OfferSection({super.key});

  final List<OfferCard> _offers = const [
    OfferCard(
      title: 'Summer Sale',
      discount: '50% OFF',
      description: 'On all furniture items',
      color: Color(0xFFFFE5E5),
      textColor: Color(0xFFD32F2F),
    ),
    OfferCard(
      title: 'New Arrivals',
      discount: '30% OFF',
      description: 'Latest collection',
      color: Color(0xFFE3F2FD),
      textColor: Color(0xFF1976D2),
    ),
    OfferCard(
      title: 'Design Package',
      discount: '40% OFF',
      description: 'Complete room setups',
      color: Color(0xFFF3E5F5),
      textColor: Color(0xFF7B1FA2),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Special Offers',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _offers.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: _OfferCardWidget(offer: _offers[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _OfferCardWidget extends StatelessWidget {
  final OfferCard offer;

  const _OfferCardWidget({required this.offer});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('/shop');
      },
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: offer.color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    offer.title,
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      color: offer.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    offer.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: offer.textColor.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Shop Now',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: offer.textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              offer.discount,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: offer.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OfferCard {
  final String title;
  final String discount;
  final String description;
  final Color color;
  final Color textColor;

  const OfferCard({
    required this.title,
    required this.discount,
    required this.description,
    required this.color,
    required this.textColor,
  });
}