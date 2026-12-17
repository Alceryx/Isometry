import 'package:flutter/material.dart';
import 'package:isometry/data_manager.dart';
import 'package:isometry/designs/dialog_design.dart';
import 'package:provider/provider.dart';

class SubtabBlocklistLayout extends StatelessWidget 
{
  final String sessionTitle; 
  final Widget exerciseLibViewer;
  final Widget blockListViewer; 
  final VoidCallback onAddTap; 

  const SubtabBlocklistLayout
  ({
    super.key,
    required this.sessionTitle, 
    required this.exerciseLibViewer,
    required this.blockListViewer,
    required this.onAddTap
  });

  @override
  Widget build(BuildContext context) 
  {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    
    return Scaffold
    (
      backgroundColor: colorScheme.onPrimary,
      body: SafeArea
      (
        child: Padding
        (
          padding: EdgeInsets.all(20),
          child: Column
          (
            children: 
            [
              Text
              (
                sessionTitle,
                style: textTheme.displayLarge?.copyWith
                (
                  color: colorScheme.primary
                ),
              ),

              TextButton
              (
                onPressed: () => Navigator.of(context).pop(), 
                child: Text('Back')
              ),

              exerciseLibViewer,

              TextButton
              (
                child: Text('Add Block'),
                onPressed: onAddTap, 
              ),

              blockListViewer,
            ], 
          ),
        )
      ),
    );
  }
}

class ExerciseLibCard extends StatefulWidget 
{
  final String grpTitle; 
  final Widget exerciseListViewer;
  
  const ExerciseLibCard
  ({
    super.key,
    required this.grpTitle,
    required this.exerciseListViewer
  });

  @override
  State<ExerciseLibCard> createState() => _ExerciseLibCardState();
}
class _ExerciseLibCardState extends State<ExerciseLibCard> 
{
  @override
  Widget build(BuildContext context) 
  {
    return SizedBox
    (
      height: 120, 
      child: Column
      (
        children: 
        [
          Text(widget.grpTitle),
          Container
          (
            constraints: BoxConstraints(maxHeight: 80), 
            child: widget.exerciseListViewer
          )
        ],
      ),
    );
  }
}

class BlockCardDesign extends StatefulWidget 
{
  const BlockCardDesign({super.key});

  @override
  State<BlockCardDesign> createState() => _BlockCardDesignState();
}
class _BlockCardDesignState extends State<BlockCardDesign> 
{
  @override
  Widget build(BuildContext context) 
  {
    final blockData = context.watch<BlockData>();

    return SizedBox
    (
      height: 120,
      child: Column
      (
        children: 
        [
          Row
          (
            children: 
            [
              Text(blockData.title), 
              TextButton
              (
                child: Text('Add Exercise'),
                onPressed: () => showCustomDialog
                (
                  context: context, 
                  pageBuilder: (context)
                  {
                    final exerciseLib = context.read<GrpList>();
                    return ChangeNotifierProvider.value
                    (
                      value: blockData,
                      child: Scaffold
                      (
                        backgroundColor: Theme.of(context).colorScheme.onPrimary,
                        body: Column
                        (
                          mainAxisSize: MainAxisSize.min,
                          children: 
                          [
                            Expanded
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
                                        return Row
                                        (
                                          children: 
                                          [
                                            Text(grpedExerciseList.items[exerciseIndex].title),
                                            TextButton
                                            (
                                              child: Text('Add'),
                                              onPressed: () 
                                              {
                                                context.read<BlockData>().blockedExercises.addItem(ExerciseInstance(rootId: grpedExerciseList.items[exerciseIndex].id));
                                                debugPrint('Instance aded');
                                              }
                                            )
                                          ],
                                        );
                                      }
                                    ),
                                  );
                                })
                              ),
                            ),
                        
                            TextButton
                            (
                              onPressed: () => Navigator.of(context).pop(), 
                              child: Text('Cancel')
                            )
                          ],
                        ),
                      ),
                    );
                  }
                )
              ),

              TextButton
              (
                child: Text('Del Block'),
                onPressed: () 
                {
                  
                },               
              )
            ],
          ),

          Container
          (
            constraints: BoxConstraints(maxHeight: 80), 
            child: ListView.builder
            (
              itemCount: blockData.blockedExercises.items.length,
              itemBuilder: (context,index)
              {
                final exerciseInstance = blockData.blockedExercises.items[index];
                return Text(context.read<GrpList>().findExercise(exerciseInstance.rootId)?.title ?? 'Missing exercise');
              }
            )
          )
        ],
      ),
    );
  }
}