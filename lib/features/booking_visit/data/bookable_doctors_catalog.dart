import 'package:graduation/features/booking_visit/model/bookable_doctor.dart';

class BookableDoctorsCatalog {
  BookableDoctorsCatalog._();

  static final List<BookableDoctor> all = _build();

  static List<BookableDoctor> _build() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return [
      BookableDoctor(
        id: 'doc_cardio_kady',
        name: 'Dr. Mohamed El-Kady',
        specialty: 'Consultant Cardiologist',
        clinicName: 'Cardiology Clinic',
        about:
            'Dr. El-Kady leads the cardiac catheterization program with a focus on heart failure and arrhythmia. He trained in Cairo and London and performs hundreds of diagnostic and interventional procedures each year.',
        feesLabel: 'Fees: 350 Egp',
        rating: 4.9,
        experienceLabel: '18 Years\nExperience',
        cardTimeLabel: '10:30 AM',
        appointmentAt: today.add(const Duration(hours: 18, minutes: 30)),
        availableDateLabel: 'Available at May 24',
        detailTimeLabel: '6:30 PM',
        dashboardDateTimeLabel: 'May 24 - 6:30 PM',
        ticketShortDate: 'May 24, 2025',
      ),
      BookableDoctor(
        id: 'doc_ped_sarah',
        name: 'Dr. Sarah El-Menshawy',
        specialty: 'Pediatric Specialist',
        clinicName: 'Children\'s Health Clinic',
        about:
            'Dr. El-Menshawy provides comprehensive care for infants and children, including growth follow-up, vaccinations, and common childhood illnesses. She emphasizes clear communication with parents.',
        feesLabel: 'Fees: 280 Egp',
        rating: 4.8,
        experienceLabel: '12 Years\nExperience',
        cardTimeLabel: '11:00 AM',
        appointmentAt: today
            .add(const Duration(days: 2))
            .add(const Duration(hours: 11)),
        availableDateLabel: 'Available at May 26',
        detailTimeLabel: '11:00 AM',
        dashboardDateTimeLabel: 'May 26 - 11:00 AM',
        ticketShortDate: 'May 26, 2025',
      ),
      BookableDoctor(
        id: 'doc_ortho_hany',
        name: 'Dr. Hany Shaker',
        specialty: 'Orthopedic Consultant',
        clinicName: 'Orthopedic & Sports Clinic',
        about:
            'Specialist in knee and shoulder arthroscopy, fracture care, and sports injuries. Dr. Shaker uses minimally invasive techniques to shorten recovery time for active patients.',
        feesLabel: 'Fees: 400 Egp',
        rating: 4.7,
        experienceLabel: '20 Years\nExperience',
        cardTimeLabel: '2:15 PM',
        appointmentAt: today
            .add(const Duration(days: 4))
            .add(const Duration(hours: 20)),
        availableDateLabel: 'Available at May 28',
        detailTimeLabel: '8:00 PM',
        dashboardDateTimeLabel: 'May 28 - 8:00 PM',
        ticketShortDate: 'May 28, 2025',
      ),
      BookableDoctor(
        id: 'doc_derma_karim',
        name: 'Dr. Karim Nassar',
        specialty: 'Dermatology & Aesthetics',
        clinicName: 'Skin & Laser Center',
        about:
            'Dr. Nassar treats acne, eczema, psoriasis, and pigmentation disorders. He also supervises laser and cosmetic dermatology procedures with a focus on safety.',
        feesLabel: 'Fees: 320 Egp',
        rating: 4.6,
        experienceLabel: '10 Years\nExperience',
        cardTimeLabel: '9:00 AM',
        appointmentAt: today.add(const Duration(days: 1, hours: 9)),
        availableDateLabel: 'Available at May 25',
        detailTimeLabel: '9:00 AM',
        dashboardDateTimeLabel: 'May 25 - 9:00 AM',
        ticketShortDate: 'May 25, 2025',
      ),
      BookableDoctor(
        id: 'doc_ent_yasmine',
        name: 'Dr. Yasmine Farouk',
        specialty: 'ENT & Sinus Specialist',
        clinicName: 'ENT Clinic',
        about:
            'Expert in sinonasal disease, chronic sinusitis, and hearing evaluation. Dr. Farouk works closely with audiology for complete ear and balance care.',
        feesLabel: 'Fees: 300 Egp',
        rating: 4.85,
        experienceLabel: '14 Years\nExperience',
        cardTimeLabel: '4:45 PM',
        appointmentAt: today.add(
          const Duration(days: 3, hours: 16, minutes: 45),
        ),
        availableDateLabel: 'Available at May 27',
        detailTimeLabel: '4:45 PM',
        dashboardDateTimeLabel: 'May 27 - 4:45 PM',
        ticketShortDate: 'May 27, 2025',
      ),
    ];
  }

  static BookableDoctor? byId(String id) {
    if (id.isEmpty) return null;
    try {
      return all.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }
}
