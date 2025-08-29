import 'package:flutter/material.dart';
import 'package:groceryshop/core/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            // Header dengan primary color dan border radius
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryColor.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Header dengan title
                  Row(
                    children: [
                      SizedBox(width: 48), // Untuk balance
                      Expanded(
                        child: Text(
                          'Profile',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Montserrat',
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          // Settings atau menu
                          _showSettingsMenu(context);
                        },
                        icon: Icon(
                          Icons.settings,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  // Profile info dengan background putih
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Profile Image
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primaryColor.withValues(
                              alpha: 0.1,
                            ),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 3,
                            ),
                          ),
                          child: Icon(
                            Icons.person,
                            size: 40,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        SizedBox(width: 16),
                        // Profile Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'John Doe',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Montserrat',
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'john.doe@example.com',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade600,
                                  fontFamily: 'Montserrat',
                                ),
                              ),
                              SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on,
                                    size: 16,
                                    color: AppColors.primaryColor,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Jakarta, Indonesia',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey.shade600,
                                      fontFamily: 'Montserrat',
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Edit Button
                        IconButton(
                          onPressed: () {
                            // Edit profile
                            _showEditProfileDialog(context);
                          },
                          icon: Icon(
                            Icons.edit,
                            color: AppColors.primaryColor,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Statistics Cards
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Orders',
                            '12',
                            Icons.shopping_bag,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            'Wishlist',
                            '8',
                            Icons.favorite,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard('Reviews', '5', Icons.star),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),

                    // Menu Items
                    _buildMenuSection('Account', [
                      _buildMenuItem(
                        'Personal Information',
                        Icons.person_outline,
                        () => _showPersonalInfo(context),
                      ),
                      _buildMenuItem(
                        'Addresses',
                        Icons.location_on_outlined,
                        () => _showAddresses(context),
                      ),
                      _buildMenuItem(
                        'Payment Methods',
                        Icons.payment,
                        () => _showPaymentMethods(context),
                      ),
                    ]),

                    SizedBox(height: 24),

                    _buildMenuSection('Preferences', [
                      _buildMenuItem(
                        'Notifications',
                        Icons.notifications_outlined,
                        () => _showNotifications(context),
                      ),
                      _buildMenuItem(
                        'Language',
                        Icons.language,
                        () => _showLanguage(context),
                      ),
                      _buildMenuItem(
                        'Theme',
                        Icons.palette_outlined,
                        () => _showTheme(context),
                      ),
                    ]),

                    SizedBox(height: 24),

                    _buildMenuSection('Support', [
                      _buildMenuItem(
                        'Help Center',
                        Icons.help_outline,
                        () => _showHelpCenter(context),
                      ),
                      _buildMenuItem(
                        'Contact Us',
                        Icons.contact_support_outlined,
                        () => _showContactUs(context),
                      ),
                      _buildMenuItem(
                        'About App',
                        Icons.info_outline,
                        () => _showAboutApp(context),
                      ),
                    ]),

                    SizedBox(height: 24),

                    // Logout Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _showLogoutDialog(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade50,
                          foregroundColor: Colors.red,
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.red.shade200),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.logout, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Logout',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Montserrat',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 24, color: AppColors.primaryColor),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
              fontFamily: 'Montserrat',
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              fontFamily: 'Montserrat',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
              fontFamily: 'Montserrat',
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildMenuItem(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryColor, size: 20),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          fontFamily: 'Montserrat',
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey.shade400,
      ),
      onTap: onTap,
    );
  }

  void _showSettingsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Settings',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Montserrat',
                color: AppColors.primaryColor,
              ),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.security, color: AppColors.primaryColor),
              title: Text('Privacy & Security'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.backup, color: AppColors.primaryColor),
              title: Text('Backup & Restore'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Profile'),
        content: Text('Edit profile functionality coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Logged out successfully!'),
                  backgroundColor: AppColors.primaryColor,
                ),
              );
            },
            child: Text('Logout'),
          ),
        ],
      ),
    );
  }

  // Placeholder methods for menu items
  void _showPersonalInfo(BuildContext context) {
    _showComingSoon(context, 'Personal Information');
  }

  void _showAddresses(BuildContext context) {
    _showComingSoon(context, 'Addresses');
  }

  void _showPaymentMethods(BuildContext context) {
    _showComingSoon(context, 'Payment Methods');
  }

  void _showNotifications(BuildContext context) {
    _showComingSoon(context, 'Notifications');
  }

  void _showLanguage(BuildContext context) {
    _showComingSoon(context, 'Language Settings');
  }

  void _showTheme(BuildContext context) {
    _showComingSoon(context, 'Theme Settings');
  }

  void _showHelpCenter(BuildContext context) {
    _showComingSoon(context, 'Help Center');
  }

  void _showContactUs(BuildContext context) {
    _showComingSoon(context, 'Contact Us');
  }

  void _showAboutApp(BuildContext context) {
    _showComingSoon(context, 'About App');
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature coming soon!'),
        backgroundColor: AppColors.primaryColor,
      ),
    );
  }
}
