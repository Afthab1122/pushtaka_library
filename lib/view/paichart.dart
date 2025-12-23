import 'package:fl_chart/fl_chart.dart' show PieChartSectionData, PieChartData, PieChart;
import 'package:flutter/material.dart' show Colors, TextStyle, StatelessWidget, BuildContext, Widget, Color, Text, SizedBox, AppBar, FontWeight, Column, ValueListenableBuilder, Scaffold;
import 'package:library_new_project/model/book_model.dart' show BookModel;
import 'package:library_new_project/service/liberary_service.dart' show LiberaryService;

class Paichart extends StatelessWidget {
  Paichart({super.key});

  final library = LiberaryService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E2A38),
        title: const Text(
          'Books chart',
          style: TextStyle(color: Color(0xFFC9A24D), fontSize: 30),
        ),
      ),

      body: ValueListenableBuilder<List<BookModel>>(
        valueListenable: library.itemNotifier,
        builder: (context, books, _) {
          final fiction =
              books.where((e) => e.catogary == 'Fiction').length;
          final nonfiction =
              books.where((e) => e.catogary == 'Nonfiction').length;
          final education =
              books.where((e) => e.catogary == 'Education').length;

          return Column(
            children: [
              const SizedBox(height: 16),

              SizedBox(
                height: 320,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 70,
                    sections: [
                      PieChartSectionData(
                        radius: 70,
                        color: Colors.red,
                        value: fiction == 0 ? 1 : fiction.toDouble(),
                        title: 'Fiction ($fiction)',
                        titleStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      PieChartSectionData(
                        radius: 70,
                        color: Colors.yellow,
                        value: nonfiction == 0 ? 1 : nonfiction.toDouble(),
                        title: 'Nonfiction ($nonfiction)',
                        titleStyle: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      PieChartSectionData(
                        radius: 70,
                        color: Colors.green,
                        value: education == 0 ? 1 : education.toDouble(),
                        title: 'Education ($education)',
                        titleStyle: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
