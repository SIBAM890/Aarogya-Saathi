import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';

class EmergencyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                children: [
                  _buildSOSButton(context),
                  const SizedBox(height: 12),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.touch_app, size: 16, color: Colors.grey),
                      SizedBox(width: 8),
                      Text("Hold 2 seconds to trigger", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 48),
                  _buildQuickContacts(),
                  const SizedBox(height: 24),
                  _buildGPSStatus(),
                ],
              ),
            ),
          ),
          _buildFooterActions(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 60, bottom: 32, left: 24, right: 24),
      decoration: const BoxDecoration(
        color: Color(0xFFFEE2E2),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCircleIcon(Icons.arrow_back, () => Navigator.pop(context)),
              Text("Emergency Help", style: AppTypography.subHeading.copyWith(color: Color(0xFF7F1D1D), fontWeight: FontWeight.w800)),
              _buildCircleIcon(Icons.translate, () {}),
            ],
          ),
          const SizedBox(height: 24),
          const Text("आपातकालीन सहायता के लिए", style: TextStyle(color: Color(0xFF991B1B), fontSize: 20, fontWeight: FontWeight.w800)),
          const Text("Press the button below for immediate help", style: TextStyle(color: Color(0xFFB91C1C), fontSize: 13, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.5), shape: BoxShape.circle),
        child: Icon(icon, color: const Color(0xFF7F1D1D), size: 24),
      ),
    );
  }

  Widget _buildSOSButton(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("SOS TRIGERRED! Relatives and Emergency services notified."), backgroundColor: Colors.red),
        );
      },
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Hold for 2 seconds to trigger SOS"), duration: Duration(seconds: 1)),
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
          ),
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              color: const Color(0xFFDC2626),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFFFE4E4), width: 8),
              boxShadow: [
                BoxShadow(color: Colors.red.withOpacity(0.4), blurRadius: 40, offset: const Offset(0, 10)),
              ],
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.sos, color: Colors.white, size: 60),
                Text("SOS", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 2)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickContacts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("QUICK CALL CONTACTS", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(100)),
              child: const Text("Trusted Contacts", style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.w800)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildContactCard("Ramesh", "Husband", "R", AppColors.primary),
        const SizedBox(height: 12),
        _buildContactCard("Meera Bai", "ASHA Worker", "M", AppColors.primary),
        const SizedBox(height: 12),
        _buildContactCard("PHC Nawapara", "Health Center", "", Colors.blue, icon: Icons.local_hospital),
      ],
    );
  }

  Widget _buildContactCard(String name, String relation, String initial, Color color, {IconData? icon}) {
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
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Center(
              child: icon != null
                  ? Icon(icon, color: color, size: 24)
                  : Text(initial, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 20)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                Text(relation, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: const Icon(Icons.call, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _buildGPSStatus() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        const Text("GPS active • High accuracy (3m)", style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildFooterActions() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.location_on),
            label: const Text("Send My Location Now", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 72),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              elevation: 4,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(Icons.home_outlined, "Home", false),
              _buildNavItem(Icons.favorite_outline, "Health", false),
              _buildNavItem(Icons.emergency, "Emergency", true),
              _buildNavItem(Icons.person_outline, "Profile", false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      children: [
        Icon(icon, color: isActive ? AppColors.primary : Colors.grey, size: 28),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: isActive ? AppColors.primary : Colors.grey, fontSize: 10, fontWeight: isActive ? FontWeight.w800 : FontWeight.w500)),
      ],
    );
  }
}
