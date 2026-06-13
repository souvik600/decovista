import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../../core/constants/app_colors.dart';

class CustomerReviews extends StatelessWidget {
  const CustomerReviews({super.key});

  final List<CustomerReview> _reviews = const [
    CustomerReview(
      name: 'Sarah Johnson',
      rating: 5.0,
      comment: 'Absolutely love my new bedroom setup! The design package was perfect and the quality exceeded my expectations.',
      image: 'https://i.pravatar.cc/150?img=1',
      date: '2 days ago',
    ),
    CustomerReview(
      name: 'Michael Chen',
      rating: 4.5,
      comment: 'Great experience! The consultation helped me design my home office perfectly. Highly recommend!',
      image: 'https://i.pravatar.cc/150?img=2',
      date: '1 week ago',
    ),
    CustomerReview(
      name: 'Emma Williams',
      rating: 5.0,
      comment: 'The gaming room package was exactly what I needed. Everything arrived on time and installation was smooth.',
      image: 'https://i.pravatar.cc/150?img=3',
      date: '2 weeks ago',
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
            'What Our Customers Say',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),

        const SizedBox(height: 16),

        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _reviews.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: _ReviewCard(review: _reviews[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final CustomerReview review;

  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(review.image),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      review.date,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              RatingBarIndicator(
                rating: review.rating,
                itemBuilder: (context, index) => const Icon(
                  Icons.star,
                  color: AppColors.rating,
                ),
                itemCount: 5,
                itemSize: 16.0,
              ),
            ],
          ),

          const SizedBox(height: 12),

          Expanded(
            child: Text(
              review.comment,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class CustomerReview {
  final String name;
  final double rating;
  final String comment;
  final String image;
  final String date;

  const CustomerReview({
    required this.name,
    required this.rating,
    required this.comment,
    required this.image,
    required this.date,
  });
}