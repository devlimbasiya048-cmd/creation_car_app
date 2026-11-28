import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

/// Syllabus Topic: CE935 Unit-3 (Dialog: Expansion Panel / ExpansionTile, Simple Dialog)
class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  final TextEditingController _msgController = TextEditingController();
  final String phoneNumber = '+91 98765 43210';
  String _selectedTopic = 'General Inquiry';

  final List<Map<String, String>> _faqs = [
    {
      'question': 'How can I reschedule my car booking?',
      'answer':
          'You can reschedule your appointment by opening the "My Bookings" tab, selecting your active booking, and picking a new preferred date & time slot at least 4 hours before the slot.',
    },
    {
      'question': 'What is the cancellation policy & fees?',
      'answer':
          'Cancellations made 24 hours prior to appointment time receive a 100% full refund directly to the original payment mode. Emergency same-day cancellations may incur nominal service slot retention fees.',
    },
    {
      'question': 'Do you provide doorstep car care service?',
      'answer':
          'Yes! We provide doorstep car wash, interior aroma steam therapy, and basic scratch removal across Rajkot. Ceramic coating and Full PPF installations require our dust-free studio setup.',
    },
    {
      'question': 'How long does PPF application take?',
      'answer':
          'A full body Paint Protection Film (TPU) application takes 2 to 3 days, which includes intensive paint decontamination, multi-stage paint correction polishing, precision computer-cut installation, and 24-hour heat curing.',
    },
  ];

  @override
  void dispose() {
    _msgController.dispose();
    super.dispose();
  }

  // Syllabus Topic: CE935 Unit-3 (Dialog: Simple Dialog)
  void _showCategorySimpleDialog() {
    showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Row(
            children: [
              Icon(Icons.category, color: AppColors.primaryOrange, size: 20),
              SizedBox(width: 8),
              Text(
                'Select Inquiry Category',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          children: [
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, 'Booking & Schedule'),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0),
                child: Text('📅 Booking & Schedule Support'),
              ),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, 'Ceramic / PPF Warranty'),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0),
                child: Text('🛡️ Ceramic & PPF Warranty'),
              ),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, 'Payment & Invoice Refund'),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0),
                child: Text('💳 Payment & Invoice Refund'),
              ),
            ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, 'Studio Location & Pickup'),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 4.0),
                child: Text('📍 Studio Location & Valet Pickup'),
              ),
            ),
          ],
        );
      },
    ).then((value) {
      if (value != null) {
        setState(() {
          _selectedTopic = value;
          _msgController.text = '[$value] ';
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Help & Support',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Contact Cards
              Row(
                children: [
                  // WhatsApp Box
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECFDF5),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFA7F3D0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CircleAvatar(
                            radius: 16,
                            backgroundColor: Color(0xFFD1FAE5),
                            child: Icon(Icons.chat_bubble, color: Colors.green, size: 16),
                          ),
                          const SizedBox(height: 10),
                          const Text('WhatsApp Support', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          const SizedBox(height: 2),
                          Text(phoneNumber, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Call Box
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF7ED),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFFFEDD5)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CircleAvatar(
                            radius: 16,
                            backgroundColor: Color(0xFFFFE4E6),
                            child: Icon(Icons.phone, color: Colors.orange, size: 16),
                          ),
                          const SizedBox(height: 10),
                          const Text('Call Studio', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          const SizedBox(height: 2),
                          Text(phoneNumber, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Category Selector using SimpleDialog
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.help_center_outlined, color: AppColors.primaryOrange, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Current Inquiry Topic', style: TextStyle(fontSize: 10, color: Colors.grey)),
                          Text(
                            _selectedTopic,
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: _showCategorySimpleDialog,
                      child: const Text('Change', style: TextStyle(color: AppColors.primaryOrange, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Syllabus Topic: CE935 Unit-3 (Dialog: Expansion Panel / ExpansionTile)
              const Text(
                'Frequently Asked Questions (FAQ)',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: List.generate(_faqs.length, (index) {
                    final item = _faqs[index];
                    return Column(
                      children: [
                        Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            leading: CircleAvatar(
                              radius: 12,
                              backgroundColor: AppColors.primaryOrange.withValues(alpha: 0.15),
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primaryOrange),
                              ),
                            ),
                            title: Text(
                              item['question']!,
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87),
                            ),
                            childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            children: [
                              Text(
                                item['answer']!,
                                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B), height: 1.4),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                        if (index < _faqs.length - 1)
                          const Divider(height: 1, color: Color(0xFFE2E8F0)),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),

      // Bottom Message Input Box with Send Button
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 12,
          left: 16,
          right: 16,
          top: 12,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2)),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _msgController,
                decoration: InputDecoration(
                  hintText: 'Type your message...',
                  hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  filled: true,
                  fillColor: const Color(0xFFF1F5F9),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor: AppColors.primaryOrange,
              radius: 22,
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white, size: 18),
                onPressed: () {
                  if (_msgController.text.trim().isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Message sent! Support agent will reply shortly.'),
                        backgroundColor: AppColors.primaryOrange,
                      ),
                    );
                    _msgController.clear();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
