import 'package:flutter/material.dart';
import 'package:isometry/data_manager.dart';
import 'package:isometry/page_program/tab_session/subtab_blocklist_layout.dart';
import 'package:provider/provider.dart';

class SubtabBlockList extends StatefulWidget 
{
  final SessionData sessionData;

  const SubtabBlockList
  ({
    super.key,
    required this.sessionData
  });

  @override
  State<SubtabBlockList> createState() => _SubtabBlockListState();
}

class _SubtabBlockListState extends State<SubtabBlockList> 
{
  @override
  Widget build(BuildContext context) 
  {
    final exerciseLib = context.read<GrpList>();
    final blockList = context.watch<BlockList>();

    return SubtabBlocklistLayout
    (
      sessionTitle: widget.sessionData.title,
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

      onAddTap: () 
      {
        // debugPrint('Adding Block');
        context.read<BlockList>().addItem
        (BlockData(
          title: 'Untitled Block', 
          blockedExercises: BlockedExerciseList()
        ));
      },

      blockListViewer: Expanded
      (
        child: ListView.builder
        (
          itemCount: blockList.items.length,
          itemBuilder: (context, index)
          {
            return ChangeNotifierProvider.value
            (
              value: context.read<BlockList>().items[index],
              child: BlockCardDesign()
            );
          }
        ),
      ),
    );
  }
}