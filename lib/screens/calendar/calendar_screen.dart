import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/cosmic_background.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.star, color: AppColors.hyperBlue),
            SizedBox(width: 8),
            Text('ManageX', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      extendBodyBehindAppBar: true,
      body: CosmicBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 100, left: 16, right: 16, bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('October', style: Theme.of(context).textTheme.displayMedium),
                      Text('2023', style: Theme.of(context).textTheme.displayMedium?.copyWith(height: 1.0)),
                      const SizedBox(height: 4),
                      const Text('Sector Alpha Schedule', style: TextStyle(color: AppColors.onSurfaceVariant)),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text('New\nEvent', style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.hyperBlue,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.deepSpace,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
                ),
                padding: const EdgeInsets.all(16),
                child: TableCalendar(
                  firstDay: DateTime.utc(2020, 10, 16),
                  lastDay: DateTime.utc(2030, 3, 14),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  headerVisible: false,
                  daysOfWeekStyle: const DaysOfWeekStyle(
                    weekdayStyle: TextStyle(color: AppColors.outline, fontSize: 12),
                    weekendStyle: TextStyle(color: AppColors.outline, fontSize: 12),
                  ),
                  calendarStyle: CalendarStyle(
                    defaultTextStyle: const TextStyle(color: Colors.white),
                    weekendTextStyle: const TextStyle(color: AppColors.onSurfaceVariant),
                    outsideTextStyle: const TextStyle(color: AppColors.outlineVariant),
                    selectedDecoration: const BoxDecoration(
                      color: AppColors.hyperBlue,
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      border: Border.all(color: AppColors.hyperBlue),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const Row(
                children: [
                  Icon(Icons.edit_calendar, color: AppColors.starGlow),
                  SizedBox(width: 8),
                  Text('Daily Agenda', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 16),
              _buildAgendaItem(
                time: '10:00 AM - 11:30 AM',
                title: 'Orbital Sync Meeting',
                description: 'Review quarter trajectories with the engineerin...',
                color: AppColors.hyperBlue,
                tags: ['Team', 'Virtual']
              ),
              const SizedBox(height: 16),
              _buildAgendaItem(
                time: '14:00 PM - 15:00 PM',
                title: 'System Diagnostics',
                description: 'Run maintenance protocol on primary servers.',
                color: AppColors.warning,
                tags: ['Maintenance']
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.deepSpace.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.outlineVariant.withOpacity(0.1)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('09:00 AM - 09:30 AM', style: TextStyle(color: AppColors.outline, fontSize: 12)),
                        SizedBox(height: 4),
                        Text('Daily Log Review', style: TextStyle(color: AppColors.outline, decoration: TextDecoration.lineThrough)),
                      ],
                    ),
                    const Icon(Icons.check_circle, color: AppColors.success),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAgendaItem({required String time, required String title, required String description, required Color color, required List<String> tags}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.deepSpace,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 120,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(time, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
                      const Icon(Icons.more_horiz, color: AppColors.outline, size: 20),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(description, style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 12),
                  Row(
                    children: tags.map((tag) => Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.outlineVariant.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(tag, style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 10)),
                    )).toList(),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
