import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/helpers.dart';
import '../../../domain/models/attendance_model.dart';
import '../../../injection.dart';
import '../login/bloc/login_bloc.dart';
import '../login/login_screen.dart';
import 'bloc/team_dashboard_bloc.dart';

class TeamDashboardScreen extends StatefulWidget {
  const TeamDashboardScreen({super.key});

  @override
  State<TeamDashboardScreen> createState() => _TeamDashboardScreenState();
}

class _TeamDashboardScreenState extends State<TeamDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TeamDashboardBloc>()..add(
        const TeamDashboardEvent.onGetTeamAttendance(),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Team Attendance'),
          centerTitle: true,
          actions: [
            PopupMenuButton(
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: const Text('Logout'),
                  onTap: () {
                    context.read<LoginBloc>().add(const LoginLogoutEvent());
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: () async {
            context.read<TeamDashboardBloc>().add(
              const TeamDashboardEvent.onGetTeamAttendance(),
            );
          },
          child: BlocBuilder<TeamDashboardBloc, TeamDashboardState>(
            builder: (context, state) {
              if (state is TeamDashboardLoadingState) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is TeamDashboardLoadedState) {
                final teamData = state.teamAttendance;

                if (teamData.isEmpty) {
                  return _buildEmptyState();
                }

                return ListView.builder(
                  itemCount: teamData.length,
                  itemBuilder: (context, index) {
                    final employee = teamData[index];
                    return _buildEmployeeCard(employee);
                  },
                );
              } else if (state is TeamDashboardErrorState) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 48,
                        color: Colors.red.shade300,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error: ${state.message}',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.red.shade600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          context.read<TeamDashboardBloc>().add(
                            const TeamDashboardEvent.onGetTeamAttendance(),
                          );
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              } else {
                return const Center(
                  child: Text('Unable to load team attendance'),
                );
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.group,
            size: 64,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            'No Team Members',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No employees found under your management',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmployeeCard(TeamAttendanceModel employee) {
    final todayRecord = employee.todayRecord;
    final hasCheckedIn = todayRecord != null;
    final hasCheckedOut = todayRecord?.isCheckedOut ?? false;

    String statusText = 'Not Checked In';
    Color statusColor = Colors.orange;

    if (hasCheckedOut) {
      statusText = 'Checked Out';
      statusColor = Colors.red;
    } else if (hasCheckedIn) {
      statusText = 'Checked In';
      statusColor = Colors.green;
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.blue.shade100,
                  child: Text(
                    employee.name[0].toUpperCase(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        employee.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Employee',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                Chip(
                  label: Text(
                    statusText,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  backgroundColor: statusColor,
                ),
              ],
            ),
            if (todayRecord != null) ...[
              const SizedBox(height: 12),
              Divider(color: Colors.grey.shade200),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      const Text(
                        'Check In',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        DateTimeHelper.formatTime(todayRecord.checkinTime),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  if (todayRecord.checkoutTime != null)
                    Column(
                      children: [
                        const Text(
                          'Check Out',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          DateTimeHelper.formatTime(todayRecord.checkoutTime!),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
