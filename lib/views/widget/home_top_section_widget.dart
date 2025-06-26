import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:task_app/controller/task_controller.dart';
import 'package:task_app/views/add_task.dart';

class homeTopSection extends StatelessWidget {
  const homeTopSection({
    super.key,
    required this.date,
    required this.controller,
  });

  final DateTime date;
  final TaskController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Container(
        decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12, blurRadius: 50, offset: Offset(0, 4))
            ]),
        child: Column(
          children: [
            SizedBox(
              height: 100,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${DateFormat.MMM().format(date)}, ',
                          style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                  color: Color(0xFF2E3A59),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 25)),
                        ),
                        Text(
                          DateFormat.y().format(date),
                          style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                  color: Color(0xFF2E3A59),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 25)),
                        ),
                      ],
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7D35F5)),
                        onPressed: () {
                          Get.to(() =>
                              AddTask(date: controller.selectedDate.value));
                        },
                        child: Text(
                          'Add Task',
                          style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500)),
                        ))
                  ],
                ),
              ),
            ),
            SizedBox(
                height: 80,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 30,
                      itemBuilder: (context, index) {
                        DateTime date =
                            DateTime.now().add(Duration(days: index));
                        return Obx(() {
                          bool isSelected = controller.selectedDate.value.day ==
                                  date.day &&
                              controller.selectedDate.value.month ==
                                  date.month &&
                              controller.selectedDate.value.year == date.year;
                          return GestureDetector(
                            onTap: () => controller.changeDate(date),
                            child: Container(
                              width: 50,
                              margin: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFFF1EBFE)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(20)),
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    DateFormat.E().format(date),
                                    style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                            color: isSelected
                                                ? const Color(0xFF7537F5)
                                                : Colors.black,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                  Text(
                                    DateFormat.d().format(date),
                                    style: GoogleFonts.inter(
                                        textStyle: TextStyle(
                                            color: isSelected
                                                ? const Color(0xFF7537F5)
                                                : Colors.black),
                                        fontWeight: FontWeight.w400),
                                  )
                                ],
                              ),
                            ),
                          );
                        });
                      }),
                )),
          ],
        ),
      ),
    );
  }
}
