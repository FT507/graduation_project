import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:graduation/features/auth/view/login.dart';
import 'package:graduation/home/data/model/home_screen_model.dart';
import 'package:graduation/shared/apptheme.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  static const routeName = 'home';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Al-Shifa Hospital',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Apptheme.primary),
        useMaterial3: true,
      ),
      home: AlShifaHomeScreen(),
    );
  }
}

class AlShifaHomeScreen extends StatelessWidget {
  AlShifaHomeScreen({super.key});

  HomeScreenModel homeScreenModel = HomeScreenModel(
    hosptialname: 'Al-Shifa',
    phone: "010 0000 0000 ",
    email: 'info@email.com',
    mainLocationName: 'Masr El Gededa',
    locationDescription: 'Alf-Maskan',
    doctorNumbers: 150,
    beds: 500,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Apptheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildHeroBanner(context),
              _buildStatsRow(context),
              _buildDoctorsSection(context),
              _buildDepartmentsSection(),
              _buildLocationSection(context),
              _buildContactSection(),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Apptheme.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SvgPicture.asset(
                "assets/svg/Symbol.svg",
                fit: BoxFit.scaleDown,
              ),
            ),
            SizedBox(width: 8),
            Text(
              homeScreenModel.hosptialname,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Apptheme.primary,
              ),
            ),
          ],
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LoginScreen()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Apptheme.primary,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text('Login'),
        ),
      ],
    ),
  );

  Widget _buildHeroBanner(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      height: MediaQuery.of(context).size.height * 0.25,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage('assets/png/HeroSection.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Symbol4', 'Emergency', '24 Hours'),
            _buildStatItem(
              'Symbol2',
              'Doctor',
              '+${homeScreenModel.doctorNumbers} Doctors',
            ),
            _buildStatItem(
              'Symbol3',
              'Capacity',
              '${homeScreenModel.beds} Beds',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String icon, String label, String value) {
    return SizedBox(
      height: 93,
      width: 128,
      child: Card(
        elevation: 4,
        color: Apptheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              SvgPicture.asset("assets/svg/${icon}.svg"),
              SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Apptheme.textPrimary,
                ),
              ),
              Text(
                label, // ← الـ label  ex: 'Doctors'
                style: const TextStyle(
                  fontSize: 12,
                  color: Apptheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorsSection(BuildContext context) {
    final doctors = <Map<String, String>>[
      {'name': 'name', 'specialty': 'specialty', 'image': ''},
      {'name': 'name', 'specialty': 'specialty', 'image': ''},
      {'name': 'name', 'specialty': 'specialty', 'image': ''},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Our Doctors'),
          const SizedBox(height: 12),
          SizedBox(
            height: 130,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: doctors.length,
              separatorBuilder: (_, __) => const SizedBox(width: 16),
              itemBuilder: (context, i) =>
                  _buildDoctorCard(homeScreenModel.doctors[i]),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDoctorCard(Map<String, String> doctor) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: Apptheme.background,
          // لو عندك صورة:
          // backgroundImage: AssetImage(doctor['image']!),
          child: const Icon(Icons.person, size: 40, color: Apptheme.primary),
        ),
        const SizedBox(height: 6),
        Text(
          doctor['name'] ?? '',
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        Text(
          doctor['specialty'] ?? '',
          style: const TextStyle(fontSize: 11, color: Apptheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildDepartmentsSection() {
    final departments = <Map<String, dynamic>>[
      {'label': 'Heart Section', 'icon': 'assets/svg/Symbol4.svg'},
      {'label': 'Children', 'icon': 'assets/svg/Symbol5.svg'},
      {'label': 'Dental', 'icon': 'assets/svg/Symbol6.svg'},
      {'label': 'Eyes', 'icon': 'assets/svg/Symbol7.svg'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('Departments'),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: departments.map((d) => _buildDepartmentItem(d)).toList(),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildDepartmentItem(Map<String, dynamic> dept) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Apptheme.background,
            borderRadius: BorderRadius.circular(12),
          ),
          child: SvgPicture.asset(dept['icon']),
        ),
        const SizedBox(height: 6),
        Text(
          dept['label'] as String,
          style: const TextStyle(fontSize: 11, color: Apptheme.textPrimary),
        ),
      ],
    );
  }

  Widget _buildLocationSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Our Location',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () {},
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                color: Apptheme.background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Icon(
                  Icons.location_on,
                  color: Apptheme.primary,
                  size: 50,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      homeScreenModel.mainLocationName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      homeScreenModel.locationDescription,
                      style: TextStyle(
                        color: Apptheme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Apptheme.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.directions, color: Apptheme.primary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24, horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Apptheme.background,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset("assets/svg/Symbol8.svg"),
          ),
          const SizedBox(height: 10),
          Text(
            'Contact Us', // ← العنوان
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            '', // ← الـ subtitle
            style: TextStyle(color: Apptheme.textSecondary, fontSize: 13),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 16),
              _buildContactRow('Symbol9', homeScreenModel.phone),
              const SizedBox(height: 8),
              _buildContactRow('Symbol10', homeScreenModel.email),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactRow(String icon, String value) {
    return SizedBox(
      height: 50,
      child: InkWell(
        onTap: () {},
        child: Card(
          elevation: 4,
          color: Apptheme.surface,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset("assets/svg/${icon}.svg"),
                const SizedBox(width: 8),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Apptheme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildSocialIcon("Symbol11"),
          const SizedBox(width: 16),
          _buildSocialIcon('Symbol12'), // بديل Twitter/X
          const SizedBox(width: 16),
          _buildSocialIcon('Symbol13'), // بديل Instagram
        ],
      ),
    );
  }

  Widget _buildSocialIcon(String icon) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: const BoxDecoration(
          color: Apptheme.background,
          shape: BoxShape.circle,
        ),
        child: SvgPicture.asset("assets/svg/${icon}.svg"),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
