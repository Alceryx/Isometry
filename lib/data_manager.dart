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

class GrpList extends ListStruct<GrpData> {}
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
  void deleteSelected(Set<ExerciseData> selected)
  {
    items.removeWhere(selected.contains);
    notifyListeners();
  }
}
class ExerciseData extends IntraData<ExerciseData>
{
  TagListLocal tags;

  ExerciseData
  ({
    required super.title,
    required this.tags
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

class SessionList extends ListStruct<SessionData>{}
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
class BlockData 
{
  final String title;
  ExerciseList exerciseList; 

  BlockData
  ({
    required this.title, 
    required this.exerciseList
  });
}