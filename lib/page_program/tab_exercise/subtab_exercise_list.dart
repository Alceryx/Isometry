import 'package:flutter/material.dart';
import 'package:isometry/designs/dialog_design.dart';
import 'package:isometry/dialog_data.dart';
import 'package:isometry/page_program/tab_exercise/subtab_exercise_list_layout.dart';
import 'package:provider/provider.dart';

import 'package:isometry/data_manager.dart';

class SubTabExerciseList extends StatefulWidget 
{
  final GrpData grpData; 

  const SubTabExerciseList
  ({
    super.key,
    required this.grpData,
  });

  @override
  State<SubTabExerciseList> createState() => _SubTabExerciseListState();
}

class _SubTabExerciseListState extends State<SubTabExerciseList> 
{
  final Set<String> _selectedIds = {};

  @override
  Widget build(BuildContext context) 
  {
    final exerciseListData = context.watch<ExerciseList>();
    bool inDeleteMode = exerciseListData.items.any
    ((exercise) => _selectedIds.contains(exercise.id));
    return SubTabExerciseListLayout
    (
      grpTitle: widget.grpData.title,
      grpSubtitle: widget.grpData.subTitle,
      inDeleteMode: inDeleteMode,
      onCornerTap: () 
      {
        if (inDeleteMode)
        {
          context.read<SessionList>().cleanUpInstances(_selectedIds);
          exerciseListData.deleteSelected(_selectedIds);
          _selectedIds.clear();
        }
        else 
        {
          showCustomDialog
          (
            context: context, 
            pageBuilder: (context) 
            {
              return ChangeNotifierProvider.value
              (
                value: exerciseListData,
                child: AddExerciseDialog(),
              );
            }
          );
        }
      },
      exerciseListBuilder: exerciseListData.items.isEmpty 
      ? PlaceHolderCard
      (
        onPlaceholderTap: () => showCustomDialog
        (
          context: context, 
          pageBuilder: (context) 
          {
            return ChangeNotifierProvider.value
            (
              value: exerciseListData,
              child: AddExerciseDialog(),
            );
          }
        ),
      )
      : ListView.builder
      (
        itemCount: exerciseListData.items.length,
        itemBuilder: (context, index)
        {
          final item = exerciseListData.items[index];
          return Padding
          (
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: ChangeNotifierProvider.value
            (
              value: item,
              child: ExerciseCard
              (              
                exerciseData: item,
                isSelected: _selectedIds.contains(item.id),
                onSelectionTap: () 
                {
                  setState(() 
                  {
                    if(_selectedIds.contains(item.id)) {_selectedIds.remove(item.id);} 
                    else {_selectedIds.add(item.id);}
                  });
                },
                onOptionTap: () => showCustomDialog
                (
                  context: context, 
                  pageBuilder: (dialogContext)
                  {
                    return MultiProvider
                    (
                      providers: 
                      [
                        ChangeNotifierProvider.value
                        (value: context.read<ExerciseList>().items[index],),
                        ChangeNotifierProvider.value
                        (value: context.read<ExerciseList>())
                      ],
                      child: EditExerciseDialog(edittingItem: item)
                    );
                  }
                )
              ),
            ),
          );
        }
      ),
    );
  }
}