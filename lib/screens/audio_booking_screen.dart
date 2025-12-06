// ============================================================================
// screens/audio_booking_screen.dart
// ============================================================================
import 'package:flutter/material.dart';
import 'package:mcp1/appointmentSucessScreen.dart';
import 'package:mcp1/messageBookingScreen.dart';
import 'package:mcp1/models/appointment_model.dart';

class AudioBookingScreen extends StatefulWidget {
  const AudioBookingScreen({super.key});

  @override
  State<AudioBookingScreen> createState() => _AudioBookingScreenState();
}

class _AudioBookingScreenState extends State<AudioBookingScreen>
    with SingleTickerProviderStateMixin {
  bool isRecording = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // Simulate booking completion - replace with actual audio processing
  void _simulateBooking() {
    // TODO: Process audio and extract appointment details
    // This is where you'd integrate voice recognition and MCP

    final newAppointment = AppointmentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      doctorName: 'Dr. Sarah Williams',
      specialty: 'General Practitioner',
      date: 'Mon. 15 Dec. 2025',
      time: 'Afternoon set: 14:00',
      hasImage: true,
    );

    // Navigate to success screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => AppointmentSuccessScreen(
          appointment: newAppointment,
          doctorName: '',
          specialty: '',
          appointmentDate: '',
          appointmentTime: '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2C3E7A), Color(0xFF4A5B9C), Color(0xFF6B5B95)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildStatusBar(),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _scaleAnimation.value,
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  const Color(0xFF9B7EDE).withOpacity(0.8),
                                  const Color(0xFF7B5EC4).withOpacity(0.6),
                                  const Color(0xFF5B3FA4).withOpacity(0.4),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFF9B7EDE,
                                  ).withOpacity(0.5),
                                  blurRadius: 60,
                                  spreadRadius: 20,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 60),
                    const Text(
                      'Book Your appointment',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 60),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildIconButton(
                          icon: Icons.chat_bubble_outline,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const MessageBookingScreen(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 40),
                        _buildMicButton(),
                        const SizedBox(width: 40),
                        _buildIconButton(
                          icon: Icons.close,
                          onTap: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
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
            '11:11',
            style: TextStyle(color: Colors.white, fontSize: 16),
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

  Widget _buildIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildMicButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          isRecording = !isRecording;
        });

        // Simulate booking after 3 seconds of "recording"
        if (isRecording) {
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted && isRecording) {
              _simulateBooking();
            }
          });
        }
      },
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Color(0xFF5B9FFF), Color(0xFF3D7EE8)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF5B9FFF).withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: isRecording ? 5 : 0,
            ),
          ],
        ),
        child: Icon(
          isRecording ? Icons.mic : Icons.mic_none,
          color: Colors.white,
          size: 36,
        ),
      ),
    );
  }
}
