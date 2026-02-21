import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeInDown(
                    duration: const Duration(milliseconds: 500),
                    child: _buildHeader()),
                FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: _buildVoiceAction(context)),
                FadeInUp(
                    delay: const Duration(milliseconds: 400),
                    child: _buildQuickActions(context)),
                FadeInUp(
                    delay: const Duration(milliseconds: 600),
                    child: _buildHealthTip()),
                const SizedBox(height: 120), // Bottom padding for FAB and Nav
              ],
            ),
          ),
          FadeInRight(
              delay: const Duration(milliseconds: 800),
              child: _buildSOSButton(context)),
          _buildBottomNav(context),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, bottom: 60, left: 24, right: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, Color(0xFF1D4A37)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.white.withOpacity(0.3), width: 2),
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuBAO_Tqi10SRuSzS_hAA9IHY_CY3xttoZY7RFkPJhvyAJfm38jubxlJFBfaTs-VBLtirjyUGSLmLr8GTiBI3dGelfDuFHj_Hqt4kfc6013HOeAO7awFp3boXEnDo_MjJLKzifPlPWzdVixL2hIEajf8y0J-IlRfTSYt4jopQ0o0z6OvNNXlAhep-Gv-sZRTDovzQaE1ErRiPpAP-vZUD6VXjOhDESVhzrn6f-5NMaUhy4bZfRkU9D2VkpvwyEsILnBaNIi9p734tOnB"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Good Morning",
                      style: AppTypography.caption
                          .copyWith(color: Colors.white.withOpacity(0.8))),
                  Text("Namaste, Sunita",
                      style: AppTypography.heading
                          .copyWith(color: Colors.white, fontSize: 22)),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_none,
                color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceAction(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -32),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/symptom_checker'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 72),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100)),
                  elevation: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.mic, size: 32),
                    ),
                    const SizedBox(width: 16),
                    const Text("Talk to Doctor Saathi",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text("Speak in Hindi / हिंदी में बोलें",
                  style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 18)),
              const SizedBox(height: 4),
              const Text("Tap and ask \"How are my reports?\"",
                  style: TextStyle(color: Colors.grey, fontSize: 14)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text("Quick Actions",
                  style: AppTypography.heading.copyWith(fontSize: 20)),
              const SizedBox(width: 12),
              Container(
                  width: 32,
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(2))),
            ],
          ),
          const SizedBox(height: 24),
          GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1,
            children: [
              _buildActionCard(
                  "My Health Card",
                  Icons.contact_emergency,
                  AppColors.primary,
                  () => Navigator.pushNamed(context, '/health_card')),
              _buildActionCard(
                  "Scan Medicine",
                  Icons.document_scanner,
                  AppColors.primary,
                  () => Navigator.pushNamed(context, '/medicine_scanner')),
              _buildActionCard(
                  "Find Hospital",
                  Icons.local_hospital,
                  AppColors.primary,
                  () => Navigator.pushNamed(context, '/doctor_profile')),
              _buildActionCard(
                  "Emergency Help",
                  Icons.medical_services,
                  AppColors.emergency,
                  () => Navigator.pushNamed(context, '/emergency')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
      String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 36),
            ),
            const SizedBox(height: 12),
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthTip() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            const Icon(Icons.lightbulb_outline,
                size: 32, color: AppColors.primary),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Daily Health Tip",
                      style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary)),
                  SizedBox(height: 4),
                  Text(
                      "Remember to drink 8 glasses of water today for better digestion.",
                      style: TextStyle(fontSize: 13, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSOSButton(BuildContext context) {
    return Positioned(
      bottom: 100,
      right: 24,
      child: GestureDetector(
        onTap: () => Navigator.pushNamed(context, '/emergency'),
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: AppColors.emergency,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                  color: AppColors.emergency.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8)),
            ],
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.emergency, color: Colors.white, size: 32),
              Text("SOS",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: FadeInUp(
        duration: const Duration(milliseconds: 500),
        child: Container(
          height: 90,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, -5)),
            ],
            border:
                Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(Icons.home_filled, "Home", true, () {}),
              _buildNavItem(Icons.description_outlined, "Records", false,
                  () => Navigator.pushNamed(context, '/health_card')),
              _buildNavItem(
                  Icons.medical_information_outlined,
                  "Medicine",
                  false,
                  () => Navigator.pushNamed(context, '/medicine_scanner')),
              _buildNavItem(Icons.account_circle_outlined, "Profile", false,
                  () => Navigator.pushNamed(context, '/doctor_profile')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
      IconData icon, String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: isActive ? AppColors.primary : Colors.grey, size: 28),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColors.primary : Colors.grey,
                fontSize: 12,
                fontWeight: isActive ? FontWeight.w800 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
