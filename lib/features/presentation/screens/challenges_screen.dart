// ignore_for_file: avoid_field_initializers_in_const_classes

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:my_challenges/core/responsive/responsive_config.dart';
import 'package:my_challenges/core/theme/app_colors.dart';
import 'package:my_challenges/features/data/models/challenge_model.dart';
import 'package:my_challenges/features/presentation/cubit/challenge_cubit.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});
  final _cardColors = const [
    Color(0xFFFFF3E0), // برتقالي فاتح
    Color(0xFFE0F7FA), // سماوي فاتح
    Color(0xFFF1F8E9), // أخضر فاتح
    Color(0xFFF3E5F5), // بنفسجي فاتح
    Color(0xFFFFFDE7), // أصفر فاتح
    Color(0xFFE3F2FD), // أزرق فاتح
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('قائمة تحدياتك'),
        centerTitle: true,
      ),
      body: BlocBuilder<ChallengeCubit, ChallengeState>(
        builder: (context, state) {
          if (state is ChallengeLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ChallengeLoaded) {
            if (state.challenges.isEmpty) {
              return const Center(
                child: Text(
                  'لا يوجد تحديات حاليًا. ابدأ تحدي جديد!',
                  style: TextStyle(fontSize: 18),
                ),
              );
            }

            final sortedChallenges =
                List<ChallengeModel>.from(
                  state.challenges,
                )..sort((a, b) {
                  if (a.status == ChallengeStatus.active &&
                      b.status != ChallengeStatus.active) {
                    return -1;
                  }
                  if (a.status != ChallengeStatus.active &&
                      b.status == ChallengeStatus.active) {
                    return 1;
                  }
                  return b.startDate.compareTo(a.startDate);
                });

            return ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              itemCount: sortedChallenges.length,
              itemBuilder: (context, index) {
                return ChallengeCard(
                  challenge: sortedChallenges[index],
                  cardColor: _cardColors[index % _cardColors.length],
                );
              },
            );
          }
          if (state is ChallengeError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('ابدأ بإضافة تحدي'));
        },
      ),
    );
  }
}

class ChallengeCard extends StatelessWidget {
  const ChallengeCard({
    required this.challenge,
    required this.cardColor,
    super.key,
  });
  final ChallengeModel challenge;

  final Color cardColor;

  Color _getStatusColor(ChallengeStatus status) {
    switch (status) {
      case ChallengeStatus.active:
        return Colors.green;
      case ChallengeStatus.success:
        return Colors.green.withAlpha(150);
      case ChallengeStatus.failed:
        return Colors.red.withAlpha(100);
    }
  }

  String _getStatusText(ChallengeStatus status) {
    switch (status) {
      case ChallengeStatus.active:
        return 'نشط';
      case ChallengeStatus.success:
        return 'نجاح';
      case ChallengeStatus.failed:
        return 'فشل';
    }
  }

  Color _getHaradnessColor(ChallengeLevel status) {
    switch (status) {
      case ChallengeLevel.light:
        return Colors.green;
      case ChallengeLevel.medium:
        return Colors.blue;
      case ChallengeLevel.strong:
        return Colors.lime;
    }
  }

  String _getHaradnessText(ChallengeLevel status) {
    switch (status) {
      case ChallengeLevel.light:
        return 'سهل';
      case ChallengeLevel.medium:
        return 'متوسط';
      case ChallengeLevel.strong:
        return 'قوي';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActive = challenge.status == ChallengeStatus.active;
    final now = DateTime.now();
    final remainingTime = challenge.endDate.difference(now);

    return Card(
      color: challenge.status == ChallengeStatus.failed
          ? Colors.redAccent
          : challenge.status == ChallengeStatus.success
          ? AppColors.primaryColor
          : cardColor,
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 8.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الصورة
          if (challenge.imagePath != null && challenge.imagePath!.isNotEmpty)
            Image.file(
              File(challenge.imagePath!),
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: Colors.grey,
                    size: 50,
                  ),
                );
              },
            ),

          Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 8.w,
                  children: [
                    const Spacer(),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: _getHaradnessColor(challenge.level),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        _getHaradnessText(challenge.level),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(challenge.status),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Text(
                        _getStatusText(challenge.status),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (isActive)
                      PopupMenuButton<ChallengeStatus>(
                        icon: const Icon(
                          Icons.more_vert,
                          color: Colors.black54,
                        ),
                        onSelected: (ChallengeStatus result) {
                          context.read<ChallengeCubit>().updateChallengeStatus(
                            challenge.id,
                            result,
                          );
                        },
                        itemBuilder: (BuildContext context) =>
                            <PopupMenuEntry<ChallengeStatus>>[
                              const PopupMenuItem<ChallengeStatus>(
                                value: ChallengeStatus.success,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  ),
                                  title: Text(
                                    'نجحت',
                                    style: TextStyle(color: Colors.green),
                                  ),
                                ),
                              ),
                              const PopupMenuItem<ChallengeStatus>(
                                value: ChallengeStatus.failed,
                                child: ListTile(
                                  leading: Icon(
                                    Icons.cancel,
                                    color: Colors.red,
                                  ),
                                  title: Text(
                                    'فشلت',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ),
                            ],
                      ),
                  ],
                ),

                Text(
                  challenge.title,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),

                8.horizontalSpace,
                // الوصف
                Text(
                  challenge.description,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color:
                        challenge.status == ChallengeStatus.failed ||
                            challenge.status == ChallengeStatus.success
                        ? Colors.white
                        : Colors.grey[700],
                  ),
                ),
                12.verticalSpace,
                Divider(
                  color:
                      challenge.status == ChallengeStatus.failed ||
                          challenge.status == ChallengeStatus.success
                      ? Colors.white
                      : null,
                ),
                8.verticalSpace,
                if (isActive && remainingTime.isNegative == false)
                  TimeInfo(
                    challenge: challenge,
                    label: 'الوقت المتبقي',
                    value: _formatDuration(remainingTime),
                    icon: Icons.timer_outlined,
                  )
                else if (challenge.completionDate != null)
                  TimeInfo(
                    challenge: challenge,
                    label: 'تاريخ الإنتهاء',
                    value: DateFormat(
                      'dd MMMM yyyy - hh:mm a',
                      'ar',
                    ).format(challenge.completionDate!),
                    icon: Icons.check_circle_outline,
                  )
                else
                  TimeInfo(
                    challenge: challenge,
                    label: 'الحالة',
                    value: 'انتهى الوقت',
                    icon: Icons.hourglass_disabled_outlined,
                  ),

                8.verticalSpace,
                TimeInfo(
                  challenge: challenge,
                  label: 'فترة التحدي',
                  value:
                      '${DateFormat('dd MMM', 'ar').format(challenge.startDate)} - ${DateFormat('dd MMM', 'ar').format(challenge.endDate)}',
                  icon: Icons.date_range_outlined,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration duration) {
    if (duration.isNegative) return 'انتهى';
    // String twoDigits(int n) => n.toString().padLeft(2, '0');
    final days = duration.inDays;
    final hours = duration.inHours.remainder(24);
    final minutes = duration.inMinutes.remainder(60);

    if (days > 0) {
      return '$days يوم و $hours ساعة';
    } else if (hours > 0) {
      return '$hours ساعة و $minutes دقيقة';
    } else {
      return '$minutes دقيقة';
    }
  }
}

class TimeInfo extends StatelessWidget {
  const TimeInfo({
    required this.label,
    required this.value,
    required this.icon,
    required this.challenge,
    super.key,
  });

  final String label;
  final String value;
  final IconData icon;
  final ChallengeModel challenge;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18.r,
          color:
              challenge.status == ChallengeStatus.failed ||
                  challenge.status == ChallengeStatus.success
              ? Colors.white
              : Colors.grey[600],
        ),
        8.horizontalSpace,
        Text(
          '$label: ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color:
                challenge.status == ChallengeStatus.failed ||
                    challenge.status == ChallengeStatus.success
                ? Colors.white
                : null,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color:
                  challenge.status == ChallengeStatus.failed ||
                      challenge.status == ChallengeStatus.success
                  ? Colors.white
                  : Colors.grey[800],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
