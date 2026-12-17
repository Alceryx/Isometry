import 'package:flutter/material.dart';

//-----------
//ABS STRUCTS
//-----------

abstract class IntraData<T extends IntraData<T>> extends ChangeNotifier
{
  String title;

  IntraData({required this.title});
  
  @mustCallSuper
  void edit(T newItem)
  {
    title = newItem.title;
    notifyListeners();
  }
} 

abstract class ListStruct<T> extends ChangeNotifier
{
  final List<T> _items = []; 
  List<T> get items => _items; 

  void addItem(T item)
  {
    _items.add(item); 
    notifyListeners(); 
  }

  void deleteItem(int index)
  {
    _items.removeAt(index);
    notifyListeners();
  }
}






//------------
//EXERCISE TAB
//------------

//GRP ------------

class GrpList extends ListStruct<GrpData> 
{
  // void deleteGrp(GrpData exerciseGrp, int grpIndex)
  // {
  //   //ID-specific deletion of exercises first
  //   // final itemIds = exerciseGrp.exercises.items.map
  //   // ((item) => item.id).toList();

  //   // for (final itemId in itemIds) 
  //   // {exerciseGrp.exercises.deleteSelected(itemId);}

  //   //Delete the grp as normal
  //   super.deleteItem(grpIndex);
  // }

  ExerciseData? findExercise(String id)
  {
    for (final grp in items)
    {
      for (final exercise in grp.exercises.items)
      {
        if (exercise.id == id)
        {
          return exercise; 
        }
      }
    }
    return null; 
  }
}
class GrpData extends IntraData<GrpData>
{
  String subTitle;
  ExerciseList exercises; 

  GrpData 
  ({
    required super.title,
    required this.subTitle,
    required this.exercises
  });

  @override 
  void edit(GrpData newItem) 
  { 
    subTitle = newItem.subTitle;
    super.edit(newItem);
  }
}

//EXERCISE ------------

class ExerciseList extends ListStruct<ExerciseData> 
{
  void deleteSelected(Set<String> ids)
  {
    items.removeWhere((item) => ids.contains(item.id));
    notifyListeners();
  }

  // @override
  // void deleteItem(Object itemId)
  // {
  //   items.removeWhere((item) => item.id == itemId);
  //   notifyListeners();
  // }
}
class ExerciseData extends IntraData<ExerciseData>
{
  final String id; 
  TagListLocal tags;

  ExerciseData
  ({
    required super.title,
    required this.id,
    required this.tags,
  });

  @override 
  void edit(ExerciseData newItem)
  {
    tags = newItem.tags; 
    super.edit(newItem); 
  }
}

//TAG ------------

class TagStyle 
{
  final Color tagColour; 
  final bool isFilled; 

  const TagStyle
  ({
    required this.tagColour,
    required this.isFilled,
  });
}
class TagData extends IntraData<TagData>
{
  TagStyle style;

  TagData
  ({
    required super.title,
    required this.style
  });

  @override
  void edit(TagData newItem)
  {
    style = newItem.style;
    super.edit(newItem);
  }
}

class TagListGlobal extends ListStruct<TagData> {}
class TagListLocal extends ListStruct<TagData> {}






//-----------
//SESSION TAB
//-----------

//SESSION ------------

class SessionList extends ListStruct<SessionData>
{
  void cleanUpInstances(Set<String> rootIds)
  {
    for (final session in items)
    {
      for (final block in session.blockList.items)
      {
        block.blockedExercises.cleanUpInstances(rootIds);
      }
    }
  }
} 
class SessionData extends IntraData<SessionData>
{
  final bool isScheduled;
  BlockList blockList; 

  SessionData
  ({
    required super.title,
    required this.isScheduled,
    required this.blockList
  });
}

//BLOCK ------------

class BlockList extends ListStruct<BlockData>{}
class BlockData extends IntraData<BlockData>
{

  BlockedExerciseList blockedExercises;

  BlockData
  ({
    required super.title,
    required this.blockedExercises
  });
}

class BlockedExerciseList extends ListStruct<ExerciseInstance>
{
  void cleanUpInstances(Set<String> rootIds)
  {
    items.removeWhere((item) => rootIds.contains(item.rootId));
    notifyListeners();
  }
}

//EXERCISE INSTANCE --------------

class ExerciseInstance extends ChangeNotifier
{
  final String rootId;
  int? sets; 
  int? reps; 
  double? holdTime;
  double? addedWeight; 

  ExerciseInstance
  ({
    required this.rootId,
    this.sets,
    this.reps,
    this.holdTime,
    this.addedWeight
  });

  void edit(ExerciseInstance newItem)
  {
    sets = newItem.sets;
    reps = newItem.reps;
    holdTime = newItem.holdTime;
    addedWeight = newItem.addedWeight;
    notifyListeners();
  }
}