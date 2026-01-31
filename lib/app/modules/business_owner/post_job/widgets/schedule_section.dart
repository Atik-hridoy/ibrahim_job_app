import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_job_controller.dart';
import 'form_field_widgets.dart';

class ScheduleSection extends StatelessWidget {
  final PostJobController controller;

  const ScheduleSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 1.24, color: const Color(0xFFF2F4F6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 2,
            offset: Offset(0, 1),
            spreadRadius: -1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.schedule, size: 20, color: Color(0xFF3164E6)),
              const SizedBox(width: 8),
              const Text(
                'Schedule',
                style: TextStyle(
                  color: Color(0xFF101828),
                  fontSize: 16,
                  fontFamily: 'Arial',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Obx(() => FormFieldWidgets.buildDateField(
                context: context,
                controller: controller,
              )),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Obx(() => FormFieldWidgets.buildTimeField(
                      context: context,
                      label: 'Start Time *',
                      value: controller.startTime.value,
                      onTap: () => controller.selectStartTime(context),
                    )),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Obx(() => FormFieldWidgets.buildTimeField(
                      context: context,
                      label: 'End Time *',
                      value: controller.endTime.value,
                      onTap: () => controller.selectEndTime(context),
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
