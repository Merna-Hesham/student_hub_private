import 'package:flutter/material.dart';
import 'package:flutter_online/data/sample_data.dart';
import 'package:flutter_online/utils/grades.dart';
import 'package:flutter_online/widgets/summary_card.dart';

class SummaryRow extends StatelessWidget{

  const SummaryRow({super.key});

  @override
  Widget build(BuildContext context){
   return Row(
     children: [
       Expanded(
         child: SummaryCard(
           value: '${allCourses.length}',
           label: 'Courses',
         ),
       ),

       const SizedBox(width: 12),

       Expanded(
         child: SummaryCard(
           value: '${totalCredits()}',
           label: 'Credits',
         ),
       ),

       const SizedBox(width: 12),

       Expanded(
         child: SummaryCard(
           value: calculateGpa().toStringAsFixed(2),
           label: 'GPA',
         ),
       ),
     ],
   );
  }
}
