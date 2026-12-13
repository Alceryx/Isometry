import 'package:flutter/material.dart';

class SubtabBlocklistLayout extends StatelessWidget 
{
  final String sessionTitle; 
  final Widget exerciseLibViewer; 

  const SubtabBlocklistLayout
  ({
    super.key,
    required this.sessionTitle, 
    required this.exerciseLibViewer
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

              exerciseLibViewer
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