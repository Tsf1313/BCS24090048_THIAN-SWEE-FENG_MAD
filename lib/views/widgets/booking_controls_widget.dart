import 'package:flutter/material.dart';
import '../../viewmodels/cruise_booking_viewmodel.dart';

class BookingControlsWidget extends StatelessWidget {
  final CruiseBookingViewModel viewModel;

  const BookingControlsWidget({super.key, required this.viewModel});

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: viewModel.selectedDate,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      viewModel.setDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Trip Preferences',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 20),

            // Date Picker Row
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Cruise Date'),
              subtitle: Text(
                '${viewModel.selectedDate.day}/${viewModel.selectedDate.month}/${viewModel.selectedDate.year}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: ElevatedButton.icon(
                onPressed: () => _selectDate(context),
                icon: const Icon(Icons.calendar_today, size: 16),
                label: const Text('Select'),
              ),
            ),
            const SizedBox(height: 8),

            // Dropdown Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Transport Mode', style: TextStyle(fontSize: 15)),
                DropdownButton<String>(
                  value: viewModel.selectedPackage,
                  items: viewModel.packages.map((String pkg) {
                    return DropdownMenuItem<String>(
                      value: pkg,
                      child: Text(pkg),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      viewModel.setPackage(newValue);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Theme Switch Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Dark Mode Theme', style: TextStyle(fontSize: 15)),
                Switch(
                  value: viewModel.isDarkMode,
                  onChanged: (bool value) => viewModel.toggleTheme(value),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}