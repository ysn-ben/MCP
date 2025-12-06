// appointment_success_screen.dart
// This screen displays after successfully booking an appointment
// Shows confirmation details and allows navigation back to home

import 'package:flutter/material.dart';
import 'package:mcp1/models/appointment_model.dart';

class AppointmentSuccessScreen extends StatelessWidget {
  // Data passed from booking screens
  final String doctorName;
  final String specialty;
  final String appointmentDate;
  final String appointmentTime;
  final String? doctorImageUrl;

  const AppointmentSuccessScreen({
    super.key,
    required this.doctorName,
    required this.specialty,
    required this.appointmentDate,
    required this.appointmentTime,
    this.doctorImageUrl,
    required AppointmentModel appointment,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6B5B95), Color(0xFF7B6BA5)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Status bar
              _buildStatusBar(),

              // Success card
              Expanded(child: Center(child: _buildSuccessCard(context))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '9:41',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: const [
              Icon(Icons.signal_cellular_4_bar, color: Colors.white, size: 16),
              SizedBox(width: 4),
              Icon(Icons.wifi, color: Colors.white, size: 16),
              SizedBox(width: 4),
              Icon(Icons.battery_full, color: Colors.white, size: 16),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success icon at the top
            Transform.translate(
              offset: const Offset(0, -30),
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFF2C3E50),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 40),
              ),
            ),

            // Success message
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Text(
                    'You have successfully made\nan appointment',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'The appointment confirmation has been sent to\nyour email.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Doctor image
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey[200],
                    ),
                    child: doctorImageUrl != null
                        ? ClipOval(
                            child: Image.network(
                              doctorImageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.person,
                                  size: 40,
                                  color: Colors.grey,
                                );
                              },
                            ),
                          )
                        : const Icon(
                            Icons.person,
                            size: 40,
                            color: Colors.grey,
                          ),
                  ),
                  const SizedBox(height: 16),

                  // Doctor name
                  Text(
                    doctorName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // Doctor specialty
                  Text(
                    specialty,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 24),

                  // Appointment details card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF6B5B95).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.calendar_today,
                            color: Color(0xFF6B5B95),
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Appointment',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$appointmentDate, $appointmentTime',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Back to home button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigate back to home and pass the new appointment data
                        Navigator.of(
                          context,
                        ).popUntil((route) => route.isFirst);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2C3E50),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Back to home',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* 
 * USAGE GUIDE:
 * ============
 * 
 * 1. Navigate to this screen after successful booking:
 * 
 *    Navigator.push(
 *      context,
 *      MaterialPageRoute(
 *        builder: (context) => AppointmentSuccessScreen(
 *          doctorName: 'Dr. Stone Gaze',
 *          specialty: 'Ear, Nose & Throat specialist',
 *          appointmentDate: 'Wednesday, 10 Jan 2024',
 *          appointmentTime: '11:00',
 *          doctorImageUrl: 'https://example.com/doctor.jpg', // optional
 *        ),
 *      ),
 *    );
 * 
 * 2. Pass appointment data back to home screen:
 * 
 *    You have two options:
 * 
 *    Option A - Using Navigator.pop with result:
 *    ------------------------------------------
 *    In your booking screens, navigate like this:
 * 
 *    final result = await Navigator.push(
 *      context,
 *      MaterialPageRoute(builder: (context) => BookingScreen()),
 *    );
 * 
 *    if (result != null && result is AppointmentModel) {
 *      // Add the new appointment to your list
 *      setState(() {
 *        appointments.add(result);
 *      });
 *    }
 * 
 *    Then in success screen, pop with data:
 * 
 *    Navigator.of(context).popUntil((route) => route.isFirst);
 *    // OR
 *    Navigator.pop(context, newAppointment);
 * 
 *    Option B - Using State Management (Recommended):
 *    -----------------------------------------------
 *    Use Provider, Riverpod, or Bloc to manage appointments globally.
 * 
 *    Example with Provider:
 * 
 *    // 1. Create an AppointmentProvider
 *    class AppointmentProvider extends ChangeNotifier {
 *      List<AppointmentModel> _appointments = [];
 * 
 *      List<AppointmentModel> get appointments => _appointments;
 * 
 *      void addAppointment(AppointmentModel appointment) {
 *        _appointments.add(appointment);
 *        notifyListeners();
 *      }
 *    }
 * 
 *    // 2. Wrap your app with ChangeNotifierProvider
 *    void main() {
 *      runApp(
 *        ChangeNotifierProvider(
 *          create: (context) => AppointmentProvider(),
 *          child: MyApp(),
 *        ),
 *      );
 *    }
 * 
 *    // 3. Add appointment after successful booking
 *    final provider = Provider.of<AppointmentProvider>(context, listen: false);
 *    provider.addAppointment(newAppointment);
 * 
 *    // 4. Listen to appointments in home screen
 *    final appointments = Provider.of<AppointmentProvider>(context).appointments;
 * 
 * 3. Example integration in MCP response handler:
 * 
 *    if (mcpResponse.success) {
 *      final newAppointment = AppointmentModel(
 *        doctorName: mcpResponse.doctorName,
 *        specialty: mcpResponse.specialty,
 *        date: mcpResponse.date,
 *        time: mcpResponse.time,
 *        hasImage: false,
 *      );
 * 
 *      // Add to global state
 *      context.read<AppointmentProvider>().addAppointment(newAppointment);
 * 
 *      // Navigate to success screen
 *      Navigator.pushReplacement(
 *        context,
 *        MaterialPageRoute(
 *          builder: (context) => AppointmentSuccessScreen(
 *            doctorName: mcpResponse.doctorName,
 *            specialty: mcpResponse.specialty,
 *            appointmentDate: mcpResponse.date,
 *            appointmentTime: mcpResponse.time,
 *          ),
 *        ),
 *      );
 *    }
 */
