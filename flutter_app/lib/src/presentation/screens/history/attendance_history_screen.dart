import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/utils/helpers.dart';
import '../../../injection.dart';
import '../../widgets/error_view.dart';
import 'bloc/attendance_history_bloc.dart';

class AttendanceHistoryScreen extends StatefulWidget {
  const AttendanceHistoryScreen({super.key});

  @override
  State<AttendanceHistoryScreen> createState() =>
      _AttendanceHistoryScreenState();
}

class _AttendanceHistoryScreenState extends State<AttendanceHistoryScreen> {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      final state = context.read<AttendanceHistoryBloc>().state;
      if (state is AttendanceHistoryLoadedState && !state.hasReachedMax) {
        _currentPage++;
        context.read<AttendanceHistoryBloc>().add(
              AttendanceHistoryEvent.onGetHistory(page: _currentPage),
            );
      }
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<AttendanceHistoryBloc>()
        ..add(const AttendanceHistoryEvent.onGetHistory(page: 1)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.attendanceHistory),
          centerTitle: true,
        ),
        body: BlocBuilder<AttendanceHistoryBloc, AttendanceHistoryState>(
          builder: (context, state) {
            if (state is AttendanceHistoryInitialState ||
                (state is AttendanceHistoryLoadingState &&
                    state.currentHistory.isEmpty)) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is AttendanceHistoryErrorState) {
              return ErrorView(
                message: state.message,
                onRetry: () {
                  _currentPage = 1;
                  context.read<AttendanceHistoryBloc>().add(
                        const AttendanceHistoryEvent.onGetHistory(page: 1),
                      );
                },
              );
            }

            final List records = state is AttendanceHistoryLoadedState
                ? state.history
                : (state is AttendanceHistoryLoadingState
                    ? state.currentHistory
                    : []);

            if (records.isEmpty) {
              return _buildEmptyState();
            }

            return RefreshIndicator(
              onRefresh: () async {
                _currentPage = 1;
                context.read<AttendanceHistoryBloc>().add(
                      const AttendanceHistoryEvent.onGetHistory(page: 1),
                    );
              },
              child: ListView.builder(
                controller: _scrollController,
                itemCount: state is AttendanceHistoryLoadedState &&
                        !state.hasReachedMax
                    ? records.length + 1
                    : records.length,
                itemBuilder: (context, index) {
                  if (index >= records.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                  final record = records[index];
                  return _buildRecordCard(record);
                },
              ),
            );
          },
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
            Icons.calendar_today,
            size: 64,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          const Text(
            AppStrings.noRecords,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordCard(dynamic record) {
    final date = DateTimeHelper.formatDate(
      DateTime.parse(record.date),
    );
    final checkinTime = DateTimeHelper.formatTime(record.checkinTime);
    final checkoutTime = record.checkoutTime != null
        ? DateTimeHelper.formatTime(record.checkoutTime)
        : AppStrings.notCheckedOut;

    final duration = record.checkoutTime != null
        ? DateTimeHelper.getTimeDifference(
            record.checkinTime,
            record.checkoutTime,
          )
        : AppStrings.inProgress;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Chip(
                  label: Text(
                    record.status.historyLabel,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.white,
                    ),
                  ),
                  backgroundColor: _getStatusColor(record.status.value),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTimeColumn(AppStrings.checkIn, checkinTime),
                _buildTimeColumn(AppStrings.checkOut, checkoutTime),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${AppStrings.duration}$duration',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeColumn(String label, String time) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'checked_in':
        return Colors.green;
      case 'checked_out':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
