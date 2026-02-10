import 'package:flutter/material.dart';

// Main container with gradient background
class StatelessContainer extends StatelessWidget {
  const StatelessContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFC3E1),
            Color(0xFFFFE5F0),
            Color(0xFFFFF0F5),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Decorative elements
          Positioned(
            top: 50,
            left: 30,
            child: DecorationStar(),
          ),
          Positioned(
            top: 100,
            right: 40,
            child: DecorationStar(),
          ),
          Positioned(
            bottom: 150,
            left: 80,
            child: DecorationHeart(),
          ),
          Positioned(
            bottom: 100,
            right: 80,
            child: DecorationHeart(),
          ),
          // Profile card
          Center(
            child: ProfileCard(),
          ),
        ],
      ),
    );
  }
}

// Decorative star widget
class DecorationStar extends StatelessWidget {
  const DecorationStar({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      '✨',
      style: TextStyle(
        fontSize: 24,
        color: Colors.pinkAccent.withOpacity(0.6),
      ),
    );
  }
}

// Decorative heart widget
class DecorationHeart extends StatelessWidget {
  const DecorationHeart({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      '💖',
      style: TextStyle(
        fontSize: 20,
        color: Colors.pink.withOpacity(0.5),
      ),
    );
  }
}

// Main profile card widget
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 380,
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.2),
            blurRadius: 30,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ProfileAvatar(),
          SizedBox(height: 20),
          ProfileName(),
          SizedBox(height: 8),
          ProfileSubtitle(text: '🌸 dreamer & creator 🌸'),
          SizedBox(height: 8),
          ProfileSubtitle(text: '✨ UI Designer & Frontend Developer ✨'),
          SizedBox(height: 20),
          HeartDivider(),
          SizedBox(height: 20),
          BiographySection(),
          SizedBox(height: 20),
          ContactInfo(
            icon: Icons.email,
            text: 'luna@example.com',
          ),
          SizedBox(height: 12),
          ContactInfo(
            icon: Icons.phone,
            text: '+1 (234) 567-890',
          ),
          SizedBox(height: 25),
          SocialButtons(),
          SizedBox(height: 20),
          FooterText(),
        ],
      ),
    );
  }
}

// Profile avatar with circular border
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Color(0xFFD8A5D8),
          width: 4,
        ),
        color: Color(0xFFFFF0F5),
      ),
      child: Center(
        child: Text(
          '🐱',
          style: TextStyle(
            fontSize: 60,
          ),
        ),
      ),
    );
  }
}

// Profile name widget
class ProfileName extends StatelessWidget {
  const ProfileName({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Tricia Arellano',
      style: TextStyle(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: Color(0xFF2D2D2D),
        fontFamily: 'serif',
        letterSpacing: 1.2,
      ),
    );
  }
}

// Profile subtitle widget
class ProfileSubtitle extends StatelessWidget {
  final String text;
  
  const ProfileSubtitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 14,
        color: Color(0xFFB5838D),
        letterSpacing: 0.5,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

// Heart divider widget
class HeartDivider extends StatelessWidget {
  const HeartDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      '💗',
      style: TextStyle(
        fontSize: 24,
      ),
    );
  }
}

// Biography section widget
class BiographySection extends StatelessWidget {
  const BiographySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFFFF0F5),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        'Hi there! 💕 I\'m a creative soul who loves turning ideas into beautiful designs. When I\'m not designing, you\'ll find me doodling, sipping boba, or cuddling my cat 🐱',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 14,
          color: Color(0xFF7D6B7D),
          height: 1.6,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}

// Contact info row widget
class ContactInfo extends StatelessWidget {
  final IconData icon;
  final String text;
  
  const ContactInfo({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Color(0xFFFFF8FA),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Color(0xFFE08E99),
            size: 20,
          ),
          SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF7D6B7D),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// Social media buttons widget
class SocialButtons extends StatelessWidget {
  const SocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SocialButton(
          label: 'Instagram',
          color: Color(0xFFEE9072),
          icon: Icons.camera_alt,
        ),
        SizedBox(width: 15),
        SocialButton(
          label: 'LinkedIn',
          color: Color(0xFFB8A5D8),
          icon: Icons.business_center,
        ),
      ],
    );
  }
}

// Individual social button widget
class SocialButton extends StatelessWidget {
  final String label;
  final Color color;
  final IconData icon;
  
  const SocialButton({
    super.key,
    required this.label,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 18,
          ),
          SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

// Footer text widget
class FooterText extends StatelessWidget {
  const FooterText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'made with 💖',
      style: TextStyle(
        fontSize: 12,
        color: Color(0xFFB5838D),
        fontStyle: FontStyle.italic,
        letterSpacing: 0.3,
      ),
    );
  }
}
