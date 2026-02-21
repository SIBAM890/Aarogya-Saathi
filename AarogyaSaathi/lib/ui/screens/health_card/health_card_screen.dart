import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';
import '../../../core/providers/health_provider.dart';

class HealthCardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<HealthProvider>(
      builder: (context, provider, child) {
        final card = provider.userCard;
        return Scaffold(
          backgroundColor: AppColors.backgroundLight,
          appBar: AppBar(
            backgroundColor: AppColors.backgroundLight,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.primary),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text("Health Card", style: AppTypography.subHeading.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800)),
            centerTitle: true,
            actions: [
              IconButton(icon: const Icon(Icons.share, color: AppColors.primary), onPressed: () {}),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildMainCard(card),
                const SizedBox(height: 32),
                _buildVisitHistory(),
              ],
            ),
          ),
          bottomNavigationBar: _buildBottomNav(),
        );
      },
    );
  }

  Widget _buildMainCard(dynamic card) {
    final name = card?.fullName ?? "Sunita Devi";
    final age = card?.age ?? 34;
    final bloodGroup = card?.bloodGroup ?? "B+";

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
        ],
        border: Border.all(color: AppColors.primary.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary.withOpacity(0.1), width: 4),
                        image: const DecorationImage(
                          image: NetworkImage("https://lh3.googleusercontent.com/aida-public/AB6AXuAuACi-TE4BV7z0ehGXPTrMenNZfVu70EECzt3RXsfKdd8i2NDVjGG_lzUlHs7Lpd1B9dVcNZxZpTMwZfqe06EF-pG2vH4AmXad3AghRDdT5ao2ylX2pP6Vale9oyB8kqfrRQyZDkbqCQvWpGAJsm_sRtsESj7TSNQUDaq7uiAcaYrwt0uUJykvVb_WX76u_6kiuVDv5_VjEdXUhCxtLigK6XgdBPc9IdX0ocQjPzsclsgNFFcR3tHoLRjcAc8UICooBchVKeCylF8E"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                      child: const Icon(Icons.verified, color: Colors.white, size: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(name, style: AppTypography.heading.copyWith(fontSize: 24)),
                const Text("ABHA ID: 12-3456-7890-1234", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(100)),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle, color: AppColors.primary, size: 14),
                      SizedBox(width: 4),
                      Text("ABHA Linked", style: TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Colors.white, Color(0xFFF0FDF4)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.primary.withOpacity(0.1), width: 2),
                  ),
                  child: Column(
                    children: [
                      Image.network("https://lh3.googleusercontent.com/aida-public/AB6AXuBw698k7tvoT6IjRusVASV1cHJMDokJWapBJGActE3woFVFV_PzJVC1B-3e0hmwh5nMqwtDVWP4IvNH5lAYqBBW_3q0emyqDfyURxaSezQCaZksJ5AxoFKnRbmLBgSOeQQbKX1CsAz2ppsqct5Ho_Lg25ZQ6r-ZlqP8Is8bI4_8OnO1Jxje9BFBTfOAFMmX04oMxs4NFx-XGAppt4TEoC7Z1gK3utJ6AUDr-8wD1dtCQC9hHchP6djib-Ap94ClgmdKufSQWbzQROWp", width: 120, height: 120),
                      const SizedBox(height: 8),
                      const Text("SCAN FOR CHECK-IN", style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(height: 1),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          const Text("AGE", style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
                          const SizedBox(height: 4),
                          Text("$age Years", style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40, child: VerticalDivider(width: 1)),
                    Expanded(
                      child: Column(
                        children: [
                          const Text("BLOOD GROUP", style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
                          const SizedBox(height: 4),
                          Text(bloodGroup, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 18)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.05)),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download, size: 18),
                    label: const Text("Download"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: BorderSide(color: AppColors.primary.withOpacity(0.2)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.qr_code_2, size: 18),
                    label: const Text("Share QR"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVisitHistory() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Recent Visits", style: AppTypography.subHeading.copyWith(fontSize: 18)),
            TextButton(onPressed: () {}, child: const Text("View All", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800))),
          ],
        ),
        const SizedBox(height: 12),
        _buildHistoryItem("Dizziness", "12 Oct 2023 • Apollo Clinic", Icons.medical_services, Colors.blue, "Follow-up"),
        const SizedBox(height: 12),
        _buildHistoryItem("Viral Fever", "05 Oct 2023 • General OPD", Icons.thermostat, Colors.red, "Completed"),
      ],
    );
  }

  Widget _buildHistoryItem(String title, String subtitle, IconData icon, Color iconColor, String status) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: iconColor.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: status == "Completed" ? AppColors.primary.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              status.toUpperCase(),
              style: TextStyle(
                color: status == "Completed" ? AppColors.primary : Colors.orange[800],
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 80,
      decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1)))),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavItem(Icons.home_outlined, "Home", false),
          _buildNavItem(Icons.badge, "Card", true),
          _buildNavItem(Icons.description_outlined, "Records", false),
          _buildNavItem(Icons.person_outline, "Profile", false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: isActive ? AppColors.primary : Colors.grey, size: 28),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: isActive ? AppColors.primary : Colors.grey, fontSize: 10, fontWeight: isActive ? FontWeight.w800 : FontWeight.w500)),
      ],
    );
  }
}
