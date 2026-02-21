import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';

class DoctorProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildSliverAppBar(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProfileHero(),
                      const SizedBox(height: 32),
                      _buildStatsGrid(),
                      const SizedBox(height: 32),
                      _buildAboutSection(),
                      const SizedBox(height: 32),
                      _buildPatientStories(),
                      const SizedBox(height: 120), // Padding for footer
                    ],
                  ),
                ),
              ),
            ],
          ),
          _buildFloatingFooter(),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.backgroundLight.withOpacity(0.8),
      floating: true,
      pinned: true,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primary),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text("Doctor Profile", style: AppTypography.subHeading.copyWith(fontWeight: FontWeight.w800)),
      centerTitle: true,
      actions: [
        IconButton(icon: const Icon(Icons.share, color: AppColors.primary), onPressed: () {}),
      ],
    );
  }

  Widget _buildProfileHero() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
                image: const DecorationImage(
                  image: NetworkImage("https://lh3.googleusercontent.com/aida-public/AB6AXuCSFg93JBqv1-jfx23_8UIDVU6NlFijavY3--DdN_a5PW1uoEJkGVNFAkvs5878Y3P9lFryAbJpnUpWbOQglwqu5hdBzm6S41-zoNn8UoFIelUMH-zthA34mXOJJv5PPGokSieYU4GqHYw1e-GOWyTav5X2KSXKvg6aWeOAfg8WMrx2wtF2Zf2d1sOgWC6SjBdfTrcUemMoi2yNugyyx-P9PoIupewkgAg9GkfpEENApy4_Br2PRqTm7SWgmwsxlmziLXCEWyWjrPza"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
              child: const Icon(Icons.verified, color: Colors.white, size: 16),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text("Dr. Sameer Verma", style: AppTypography.heading.copyWith(fontSize: 32)),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(100)),
              child: const Text("General Physician", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 12, letterSpacing: 0.5)),
            ),
            const SizedBox(width: 8),
            const Text("• 12 years exp", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(color: AppColors.emerald.withOpacity(0.1), borderRadius: BorderRadius.circular(100), border: Border.all(color: AppColors.emerald.withOpacity(0.2))),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 10, height: 10, decoration: const BoxDecoration(color: AppColors.emerald, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              const Text("LIVE AVAILABILITY", style: TextStyle(color: AppColors.emerald, fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 1)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        _buildStatItem(Icons.group, "500+", "Patients"),
        const SizedBox(width: 12),
        _buildStatItem(Icons.star, "4.8", "Rating"),
        const SizedBox(width: 12),
        _buildStatItem(Icons.calendar_today, "12+", "Years Exp"),
      ],
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withOpacity(0.05)),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 20)),
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("About", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 20)),
        const SizedBox(height: 12),
        Text(
          "Dr. Sameer Verma is a highly experienced General Physician specializing in internal medicine and preventive care. He is dedicated to providing compassionate healthcare and focusing on long-term patient wellness.",
          style: TextStyle(color: Colors.grey[600], fontSize: 15, height: 1.6),
        ),
      ],
    );
  }

  Widget _buildPatientStories() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Patient Stories", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 20)),
            TextButton(onPressed: () {}, child: const Text("View all", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700))),
          ],
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildStoryCard("RK", "Rahul Kapoor", "Dr. Sameer is very patient and explained everything clearly. Highly recommend!"),
              const SizedBox(width: 16),
              _buildStoryCard("MS", "Meera Sharma", "The best general physician in the city. Very approachable and professional."),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStoryCard(String initial, String name, String text) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.orange, size: 14)),
          ),
          const SizedBox(height: 12),
          Text("\"$text\"", style: TextStyle(color: Colors.grey[700], fontStyle: FontStyle.italic, fontSize: 14, height: 1.4)),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(radius: 14, backgroundColor: AppColors.primary.withOpacity(0.2), child: Text(initial, style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold))),
              const SizedBox(width: 8),
              Text(name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingFooter() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20)],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.call),
                label: const Text("Call Now"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  foregroundColor: AppColors.primary,
                  elevation: 0,
                  minimumSize: const Size(double.infinity, 64),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.calendar_month),
                label: const Text("Book Appointment"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 64),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                  elevation: 8,
                  shadowColor: AppColors.primary.withOpacity(0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
