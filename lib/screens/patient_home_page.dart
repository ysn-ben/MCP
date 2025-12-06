// ============================================================================
// screens/patient_home_page.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:mcp1/audioBookingScreen.dart';
import 'package:mcp1/models/appointment_model.dart' hide AppointmentModel;

class PatientHomePage extends StatefulWidget {
  const PatientHomePage({super.key});

  @override
  State<PatientHomePage> createState() => _PatientHomePageState();
}

class _PatientHomePageState extends State<PatientHomePage> {
  // List of appointments - this will be updated when new appointments are booked
  List<AppointmentModel> appointments = [
    AppointmentModel(
      id: '1',
      doctorName: 'Dr. Stone Gaze',
      specialty: 'Ear, Nose & Throat specialist',
      date: 'Wed. 10 Dec. 2025',
      time: 'Morning set: 11:00',
      hasImage: true,
    ),
    AppointmentModel(
      id: '2',
      doctorName: 'Dr. Karboui Midani',
      specialty: 'Dentist',
      date: 'Wed. 12 Dec. 2025',
      time: 'Morning set: 10:00',
      hasImage: false,
    ),
  ];

  // Navigate to booking screen and handle the result
  Future<void> _navigateToBooking(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AudioBookingScreen()),
    );

    // If a new appointment was created, add it to the list
    if (result != null && result is AppointmentModel) {
      setState(() {
        appointments.insert(0, result); // Add new appointment at the top
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 20),
              _buildAppointmentsList(),
              const SizedBox(height: 24),
              _buildActionCards(context),
              const SizedBox(height: 24),
              _buildCovidBanners(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hi Yacine !',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'May you always in a good condition',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
            ],
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_outlined),
            iconSize: 28,
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentsList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: appointments
            .map(
              (appointment) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: AppointmentCard(appointment: appointment),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildActionCards(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _navigateToBooking(context),
              child: ActionCard(
                icon: Icons.calendar_month,
                title: 'Book an\nAppointment',
                subtitle: 'Find a Doctor or\nspecialist',
                backgroundColor: Colors.purple[50]!,
                iconColor: Colors.purple[700]!,
                iconBackgroundColor: Colors.purple[200]!,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ActionCard(
              icon: Icons.qr_code_scanner,
              title: 'Appointment\nwith QR',
              subtitle: 'Queuing without the\nhustle',
              backgroundColor: Colors.teal[50]!,
              iconColor: Colors.teal[700]!,
              iconBackgroundColor: Colors.teal[200]!,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCovidBanners() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          CovidBanner(
            gradient: LinearGradient(
              colors: [Colors.blue[500]!, Colors.blue[400]!],
            ),
          ),
          const SizedBox(height: 16),
          CovidBanner(
            gradient: LinearGradient(
              colors: [Colors.red[500]!, Colors.red[400]!],
            ),
          ),
        ],
      ),
    );
  }
}
