import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/custom_button.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  final List<HeroBanner> _banners = [
    HeroBanner(
      title: 'Transform Your Space',
      subtitle: 'Discover beautiful furniture and designs',
      image: 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7',
      primaryAction: 'Shop Now',
      secondaryAction: 'Explore',
    ),
    HeroBanner(
      title: 'Ready-Made Room Designs',
      subtitle: 'Complete packages designed by professionals',
      image: 'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6',
      primaryAction: 'View Packages',
      secondaryAction: 'Learn More',
    ),
    HeroBanner(
      title: 'Up to 50% Off',
      subtitle: 'Limited time seasonal offers',
      image: 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc',
      primaryAction: 'Shop Sale',
      secondaryAction: 'View All',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          carouselController: _controller,
          options: CarouselOptions(
            height: 400,
            viewportFraction: 1.0,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            },
          ),
          items: _banners.map((banner) {
            return Builder(
              builder: (BuildContext context) {
                return _BannerItem(banner: banner);
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 16),

        // Dots Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _banners.asMap().entries.map((entry) {
            return GestureDetector(
              onTap: () => _controller.animateToPage(entry.key),
              child: Container(
                width: _current == entry.key ? 24.0 : 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: _current == entry.key
                      ? AppColors.primary
                      : AppColors.greyLight,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _BannerItem extends StatelessWidget {
  final HeroBanner banner;

  const _BannerItem({required this.banner});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: NetworkImage(banner.image),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.4),
            BlendMode.darken,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              banner.title,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              banner.subtitle,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 32),
            SingleChildScrollView(
              child: Row(
                children: [
                  CustomButton(
                    text: banner.primaryAction,
                    onPressed: () {
                      context.push('/shop');
                    },
                  ),
                  const SizedBox(width: 12),
                  CustomButton(
                    text: banner.secondaryAction,
                    onPressed: () {
                      context.push('/designs');
                    },
                    isOutlined: true,
                    backgroundColor: Colors.white,
                    textColor: AppColors.primary,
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

class HeroBanner {
  final String title;
  final String subtitle;
  final String image;
  final String primaryAction;
  final String secondaryAction;

  HeroBanner({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.primaryAction,
    required this.secondaryAction,
  });
}