import 'package:flutter/material.dart';
import 'package:isometry/designs/dialog_design.dart';
import 'package:isometry/data_manager.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

class GrpEditDialog extends StatefulWidget 
{
  final GrpData edittingItem;
  final int index; 

  const GrpEditDialog
  ({
    super.key,
    required this.index,
    required this.edittingItem
  });

  @override
  State<GrpEditDialog> createState() => _GrpEditDialogState();
}

class _GrpEditDialogState extends State<GrpEditDialog> 
{
  late final TextEditingController titleController 
    = TextEditingController(text: widget.edittingItem.title);
  late final TextEditingController subtitleController
    = TextEditingController(text: widget.edittingItem.subTitle);

  @override
  void dispose() 
  {
    titleController.dispose();
    subtitleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) 
  {
    return CustomDialog
    (
      dialogTitle: 'EDITING', 

      firstField: DialogTextField
      (
        fieldTitle: 'TITLE', 
        textFieldController: titleController, 
        hintText: 'NEW TITLE'
      ),

      secondField: DialogTextField
      (
        fieldTitle: 'SUBTITLE', 
        textFieldController: subtitleController, 
        hintText: 'NEW SUBTITLE'
      ),

      leftButtonText: 'CANCEL', 
      rightButtonText: 'SAVE',

      onLeftTap: () => Navigator.pop(context),  
      
      onRightTap: ()
      {
        context.read<GrpData>().edit
        (
          GrpData
          (
            title: titleController.text, 
            subTitle: subtitleController.text, 
            exercises: ExerciseList()
          )
        );
        Navigator.pop(context);
      }, 
      
      cornerButton: CornerButton
      (
        img: 'assets/ui/button_close.svg', 
        onCornerTap: ()
        {
          final Set<String> itemIds = widget.edittingItem.exercises.items.map((exercise) => exercise.id).toSet();
          context.read<SessionList>().cleanUpInstances(itemIds);
          context.read<GrpList>().deleteItem(widget.index);
          Navigator.pop(context);
        },
      ),
    );
  }
}

class AddGrpDialog extends StatefulWidget 
{
  const AddGrpDialog({super.key});

  @override
  State<AddGrpDialog> createState() => _AddCardDialogState();
}

class _AddCardDialogState extends State<AddGrpDialog> 
{
  final TextEditingController titleController = TextEditingController();
  final TextEditingController subtitleController = TextEditingController();

  @override
  void dispose() 
  {
    titleController.dispose();
    subtitleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) 
  {
    return CustomDialog
    (
      dialogTitle: 'ADDING', 
      firstField: DialogTextField
      (
        fieldTitle: 'TITLE', 
        textFieldController: titleController, 
        hintText: 'NEW TITLE'
      ), 
      secondField: DialogTextField
      (
        fieldTitle: 'SUBTITLE',
        textFieldController: subtitleController,
        hintText: 'NEW SUBTITLE',
      ),
      
      rightButtonText: 'ADD',
      onRightTap: () 
      {
        final newGrp = GrpData
        (
          title: titleController.text, 
          subTitle: subtitleController.text,
          exercises: ExerciseList(),
        );

        context.read<GrpList>().addItem(newGrp);
        Navigator.pop(context);
      }, 

      leftButtonText: 'CANCEL',
      onLeftTap: () => Navigator.pop(context), 
      
    );
  }
}

class AddExerciseDialog extends StatefulWidget 
{
  final TagListLocal localTags = TagListLocal(); 

  AddExerciseDialog({super.key,});

  @override
  State<AddExerciseDialog> createState() => _AddExerciseDialogState();
}

class _AddExerciseDialogState extends State<AddExerciseDialog> 
{
  final TextEditingController titleController = TextEditingController();

  @override
  void dispose() 
  {
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) 
  {
    return CustomDialog
    (
      dialogTitle: 'ADDING', 
      firstField: DialogTextField
      (
        fieldTitle: 'TITLE', 
        textFieldController: titleController, 
        hintText: 'NEW TITLE'
      ), 
      secondField: DialogDropdownField
      (
        fieldTitle: 'TAGS', 
        localTags: widget.localTags
      ),
      
      rightButtonText: 'ADD',
      onRightTap: () 
      {
        final newExercise = ExerciseData
        (
          id: _uuid.v4(),
          title: titleController.text, 
          tags: widget.localTags,
        );

        context.read<ExerciseList>().addItem(newExercise);
        Navigator.pop(context);
      }, 

      leftButtonText: 'CANCEL',
      onLeftTap: () => Navigator.pop(context), 
      
    );
  }
}

class EditExerciseDialog extends StatefulWidget 
{
  final ExerciseData edittingItem;

  const EditExerciseDialog
  ({
    super.key,
    required this.edittingItem,
  });
  
  @override
  State<EditExerciseDialog> createState() => _EditExerciseDialogState();
}

class _EditExerciseDialogState extends State<EditExerciseDialog> 
{
  late final TextEditingController titleController 
  = TextEditingController(text: widget.edittingItem.title);

  @override
  void dispose() 
  {
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) 
  {
    return CustomDialog
    (
      dialogTitle: 'EDITTING', 
      
      firstField: DialogTextField
      (
        fieldTitle: 'TITLE', 
        textFieldController: titleController, 
        hintText: 'NEW TITLE'
      ), 
      
      secondField: DialogDropdownField
      (
        fieldTitle: 'TAGS', 
        localTags: widget.edittingItem.tags
      ), 
      
      leftButtonText: 'Cancel', 
      
      rightButtonText: 'Save', 
      
      onLeftTap: () => Navigator.pop(context), 
      
      onRightTap: () 
      {
        context.read<ExerciseData>().edit
        (
          ExerciseData
          (
            id: "",
            title: titleController.text, 
            tags: widget.edittingItem.tags
          )
        );
        Navigator.pop(context);
      },

      cornerButton: CornerButton
      (
        img: 'assets/ui/button_close.svg', 
        onCornerTap: () 
        {
          context.read<SessionList>().cleanUpInstances({widget.edittingItem.id});
          context.read<ExerciseList>().deleteSelected({widget.edittingItem.id});
          Navigator.pop(context);
        }
      ),
    );
  }
}