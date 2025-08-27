import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart' as intl;
import 'package:my_challenges/core/functions/save_img.dart';
import 'package:my_challenges/core/responsive/responsive_config.dart';
import 'package:my_challenges/features/data/models/challenge_model.dart';
import 'package:my_challenges/features/main_layout/cubit/main_layout_cubit.dart';
import 'package:my_challenges/features/presentation/cubit/challenge_cubit.dart';
import 'package:uuid/uuid.dart';

class AddChallengeScreen extends StatefulWidget {
  const AddChallengeScreen({super.key});

  @override
  State<AddChallengeScreen> createState() => _AddChallengeScreenState();
}

class _AddChallengeScreenState extends State<AddChallengeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryController = TextEditingController();

  ChallengeLevel _selectedLevel = ChallengeLevel.light;
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 1));
  File? _imageFile;

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      final temporaryImageFile = File(pickedFile.path);
      final permanentPath = await saveImagePermanently(temporaryImageFile);
      setState(() {
        _imageFile = File(permanentPath);
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_endDate.isBefore(_startDate)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تاريخ النهاية بيبقا في المستقبل'),
          ),
        );
        return;
      }

      final newChallenge = ChallengeModel(
        id: const Uuid().v4(),
        title: _titleController.text,
        description: _descriptionController.text,
        category: _categoryController.text,
        imagePath: _imageFile?.path,
        level: _selectedLevel,
        startDate: _startDate,
        endDate: _endDate,
        status: ChallengeStatus.active,
      );

      context.read<ChallengeCubit>().addChallenge(newChallenge);
      context.read<MainLayoutCubit>().changeNavBarIndex(0);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ضيف تحدي جديد'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'هتعمل ايه'),
                validator: (value) =>
                    value!.isEmpty ? 'الرجاء إدخال عنوان' : null,
              ),
              16.verticalSpace,

              TextFormField(
                controller: _descriptionController,
                maxLines: 6,
                minLines: 2,
                decoration: const InputDecoration(
                  labelText: 'اوصف التحدي',
                  alignLabelWithHint: true,
                ),
                validator: (value) =>
                    value!.isEmpty ? 'الرجاء إدخال وصف' : null,
              ),
              16.verticalSpace,
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: 'تبع أنهي نشاط (الفئة)',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'الرجاء إدخال فئة' : null,
              ),
              24.verticalSpace,
              DropdownButtonFormField<ChallengeLevel>(
                initialValue: _selectedLevel,
                decoration: const InputDecoration(labelText: 'مستوى التحدي'),
                items: ChallengeLevel.values.map((level) {
                  return DropdownMenuItem(
                    value: level,
                    child: Text(
                      level == ChallengeLevel.light
                          ? 'خفيف'
                          : level == ChallengeLevel.medium
                          ? 'متوسط'
                          : 'قوي',
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedLevel = value;
                    });
                  }
                },
              ),
              24.verticalSpace,
              Row(
                children: [
                  Expanded(
                    child: _imageFile == null
                        ? const Text('لم يتم اختيار صورة.')
                        : Image.file(_imageFile!, height: 100),
                  ),
                  TextButton.icon(
                    onPressed: _pickImage,
                    icon: const Icon(Icons.image),
                    label: const Text('اختار صورة'),
                  ),
                ],
              ),
              24.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildDateTimePicker(
                    context: context,
                    label: 'هتبدأ امتا',
                    date: _startDate,
                    onChanged: (newDate) {
                      setState(() {
                        _startDate = newDate;
                      });
                    },
                  ),
                  _buildDateTimePicker(
                    context: context,
                    label: 'حدد وقت النهاية',
                    date: _endDate,
                    onChanged: (newDate) {
                      setState(() {
                        _endDate = newDate;
                      });
                    },
                  ),
                ],
              ),
              32.verticalSpace,
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                ),
                child: Text('ابدأ', style: TextStyle(fontSize: 18.sp)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateTimePicker({
    required BuildContext context,
    required String label,
    required DateTime date,
    required ValueChanged<DateTime> onChanged,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
        8.verticalSpace,
        ElevatedButton(
          onPressed: () async {
            final newDate = await showDatePicker(
              context: context,
              initialDate: date,
              firstDate: DateTime.now().subtract(const Duration(days: 30)),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (newDate == null) return;

            final newTime = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.fromDateTime(date),
            );
            if (newTime == null) return;

            final newDateTime = DateTime(
              newDate.year,
              newDate.month,
              newDate.day,
              newTime.hour,
              newTime.minute,
            );
            onChanged(newDateTime);
          },
          child: Text(
            intl.DateFormat('dd MMM  hh:mm a', 'ar').format(date),
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400),
          ),
        ),
      ],
    );
  }
}
