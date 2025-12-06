import 'package:flutter/material.dart';
import 'package:mcp1/audioBookingScreen.dart';

// Import the message booking screen
// TODO: Create message_booking_screen.dart in the same directory
// and paste the MessageBookingScreen code there
// For now, the class is included at the bottom of this file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Patient Home',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple, fontFamily: 'Inter'),
      home: const PatientHomePage(),
    );
  }
}

class PatientHomePage extends StatelessWidget {
  const PatientHomePage({super.key});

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
    final appointments = [
      AppointmentModel(
        doctorName: 'Dr. Stone Gaze',
        specialty: 'Ear, Nose & Throat specialist',
        date: 'Wed. 10 Dec. 2025',
        time: 'Morning set: 11:00',
        hasImage: true,
        id: '',
      ),
      AppointmentModel(
        doctorName: 'Dr. Karboui Midani',
        specialty: 'Dentist',
        date: 'Wed. 12 Dec. 2025',
        time: 'Morning set: 10:00',
        hasImage: false,
        id: '',
      ),
    ];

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
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AudioBookingScreen(),
                  ),
                );
              },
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
