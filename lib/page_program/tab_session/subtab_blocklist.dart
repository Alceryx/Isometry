import 'package:flutter/material.dart';
import 'package:isometry/data_manager.dart';
import 'package:isometry/page_program/tab_session/subtab_blocklist_layout.dart';
import 'package:provider/provider.dart';

class SubtabBlockList extends StatefulWidget 
{
  const SubtabBlockList({super.key});

  @override
  State<SubtabBlockList> createState() => _SubtabBlockListState();
}

class _SubtabBlockListState extends State<SubtabBlockList> 
{
  @override
  Widget build(BuildContext context) 
  {
    final exerciseLib = context.read<GrpList>();

    return SubtabBlocklistLayout
    (
      sessionTitle: 'Placeholder Sess Title',
      exerciseLibViewer: Expanded
      (
        child: ListView.builder
        (
          itemCount: exerciseLib.items.length,
          itemBuilder: ((context, grpIndex) 
          {
            final exerciseGrp = exerciseLib.items[grpIndex];

            return ExerciseLibCard
            (
              grpTitle: exerciseGrp.title,
              exerciseListViewer: ListView.builder
              (
                shrinkWrap: true,
                itemCount: exerciseGrp.exercises.items.length,
                itemBuilder: (context, exerciseIndex)
                {
                  final grpedExerciseList = exerciseLib.items[grpIndex].exercises;
                  return Text(grpedExerciseList.items[exerciseIndex].title);
                }
              ),
            );
          })
        ),
      ),
    );
  }
}