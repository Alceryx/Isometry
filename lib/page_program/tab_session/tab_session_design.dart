
import 'package:flutter/material.dart';
import 'package:isometry/data_manager.dart';
import 'package:provider/provider.dart';

class SessionCardDesign extends StatelessWidget 
{
  const SessionCardDesign
  ({
    super.key,
    required this.onOptionTap,
    required this.onCardTap
  });

  final VoidCallback? onOptionTap;
  final VoidCallback? onCardTap; 

  @override
  Widget build(BuildContext context) 
  {
    final sessionData = context.watch<SessionData>(); 

    return GestureDetector
    (
      onTap: onCardTap,
      child: Row
      (
        children: 
        [
          Text(sessionData.title),
          Spacer(),
          TextButton
          (
            onPressed: onOptionTap,
            child: Text('Edit')
          )
        ],
      ),
    );
  }
}