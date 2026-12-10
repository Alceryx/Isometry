import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:isometry/data_manager.dart';
import 'package:isometry/designs/dialog_design.dart';
import 'package:isometry/designs/text_trim.dart';
import 'package:provider/provider.dart';

class TabExerciseListDesign extends StatelessWidget 
{
  final String grpTitle; 
  final String grpSubtitle;
  final VoidCallback onAddTap;
  final Widget exerciseListBuilder;

  const TabExerciseListDesign
  ({
    super.key,
    required this.grpTitle,
    required this.grpSubtitle,
    required this.onAddTap,
    required this.exerciseListBuilder
  });

  @override
  Widget build(BuildContext context) 
  {
    final double grpInfoBottomHeight = 64;
    final double listNavigatorHeight = grpInfoBottomHeight * 135/194; 
    final double grpInfoSubtitleHeight = 40;
    final double cornerSize = 25; 
    return Scaffold
    (
      backgroundColor: Theme.of(context).colorScheme.onPrimary,
      body: SafeArea
      (
        child: Padding
        (
          padding: const EdgeInsets.all(20),
          child: Column
          (
            children: 
            [
              Stack
              (
                children: 
                [
                  //-------------
                  //GRP INFO CARD
                  //-------------
              
                  Column
                  (
                    children: 
                    [
                      SizedBox
                      (
                        height: grpInfoSubtitleHeight,
                        child: Row
                        (
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: 
                          [
                            ClipPath
                            (
                              clipper: SubtitleClipper(),
                              child: ColoredBox
                              (
                                color: Theme.of(context).colorScheme.secondary,
                                child: Padding
                                (
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                  child: Row(
                                    children: 
                                    [
                                      Text
                                      (
                                        grpSubtitle, 
                                        style: Theme.of(context).textTheme.displayMedium?.
                                        copyWith(color: Theme.of(context).colorScheme.onPrimary),
                                      ),
                                      SizedBox(width: 30,)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      //GRP TITLE
                      SizedBox
                      (
                        width: double.infinity,
                        child: ColoredBox
                        (
                          color: Theme.of(context).colorScheme.secondary,
                          child: Padding
                          (
                            padding: const EdgeInsets.only
                            (left: 10, right: 10, top: 10, bottom: 5),
                            child: TextTrimmer
                            (
                              content: grpTitle, 
                              style: Theme.of(context).textTheme.displayLarge, 
                              textColor: Theme.of(context).colorScheme.onPrimary, 
                              trimMetrics: TrimMetrics.mainTypeface
                            )
                          ),
                        )
                      ),
              
                      SizedBox
                      (
                        height: grpInfoBottomHeight,
                        child: Row
                        (
                          children: 
                          [
                            SvgPicture.asset('assets/ui/tab_exercise/title_bl.svg'),
                            Expanded(child: SvgPicture.asset('assets/ui/tab_exercise/title_expandable.svg', fit: BoxFit.fill,)),
                            SvgPicture.asset('assets/ui/tab_exercise/title_br.svg'),
                          ],
                        ),
                      )
                    ], // COL FOR GRP INFO CARD
                  ),

                  Positioned
                  (
                    left: 0,
                    bottom: 0,
                    child: GestureDetector
                    (
                      onTap: () => Navigator.of(context).pop(),
                      child: SizedBox
                      (
                        height: grpInfoBottomHeight / 1.5,
                        child: SvgPicture.asset('assets/ui/tab_exercise/list_back.svg')
                      ),
                    ),
                  )
                ], //STACK FOR GRP DATA INFO
              ),

              //-------------
              //EXERCISE GRID
              //-------------

              Expanded
              (
                child: Stack
                (
                  children: 
                  [
                    Column
                    (
                      children: 
                      [
                        SizedBox
                        (
                          height: listNavigatorHeight,
                          child: Row
                          (
                            children: 
                            [
                              GestureDetector
                              (
                                onTap: onAddTap,
                                child: SvgPicture.asset('assets/ui/tab_exercise/list_add.svg')
                              ),
                              SvgPicture.asset('assets/ui/tab_exercise/list_link.svg'),
                              Expanded(child: SizedBox()),
                              SvgPicture.asset('assets/ui/tab_exercise/list_sort.svg')
                            ], // ROW FOR LIST NAVIGATION
                          ),
                        ),
                
                        SizedBox
                        (
                          height: cornerSize,
                          child: Row
                          (
                            children: 
                            [
                              SvgPicture.asset('assets/ui/tab_exercise/list_tl.svg'),
                              Expanded(child: SvgPicture.asset('assets/ui/tab_exercise/list_t.svg', fit: BoxFit.fill,)),
                              SvgPicture.asset('assets/ui/tab_exercise/list_tr.svg')
                            ], //LIST TOP ROW
                          ),
                        ),
                        
                        Expanded
                        (
                          child: Row
                          (
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: 
                            [
                              SizedBox
                              (
                                width: cornerSize,
                                child: SvgPicture.asset('assets/ui/tab_exercise/list_l.svg', fit: BoxFit.fill,)
                              ),
                              Expanded
                              (
                                child: SizedBox
                                (
                                  child: ColoredBox
                                  (color: Theme.of(context).colorScheme.surface),
                                ),
                              ),
                              SizedBox
                              (
                                width: cornerSize,
                                child: SvgPicture.asset('assets/ui/tab_exercise/list_r.svg',fit: BoxFit.fill)
                              )
                            ],
                          ),
                        ),
                
                        SizedBox
                        (
                          height: cornerSize,
                          child: Row
                          (
                            children: 
                            [
                              SvgPicture.asset('assets/ui/tab_exercise/list_bl.svg'),
                              Expanded(child: SvgPicture.asset('assets/ui/tab_exercise/list_b.svg', fit: BoxFit.fill,)),
                              SvgPicture.asset('assets/ui/tab_exercise/list_br.svg')
                            ], //LIST BOTTOM ROW
                          ),
                        )
                      ],
                    ),
                    
                    Padding
                    (
                      padding: const EdgeInsets.only
                      (top: 50.0, left: 15, right: 15, bottom: 20),
                      child: exerciseListBuilder
                    )
                  ], //STACK FOR EXERCISE LIST
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}

class ExerciseCard extends StatelessWidget 
{
  final ExerciseData exerciseData; 
  final VoidCallback onOptionTap; 

  const ExerciseCard
  ({
    super.key, 
    required this.exerciseData,
    required this.onOptionTap
  });

  @override
  Widget build(BuildContext context) 
  {
    final exerciseData = context.watch<ExerciseData>();
    return SizedBox
    (
      height: 55,
      child: Row
      (
        children: 
        [
          GestureDetector
          (
            onTap: onOptionTap,
            child: SvgPicture.asset('assets/ui/tab_exercise/list_option.svg')
          ),
          SizedBox(width: 7,),
          Expanded
          (
            child: Column
            (
              crossAxisAlignment: CrossAxisAlignment.start,
              children: 
              [
                TextTrimmer
                (
                  content: exerciseData.title.isNotEmpty 
                  ? exerciseData.title
                  : "Exercise 1", 
                  trimMetrics: TrimMetrics.mainTypeface,
                  style: Theme.of(context).textTheme.titleMedium,
                  textColor: Theme.of(context).colorScheme.secondary,
                ),
                SizedBox(height: 5,),
                  
                Expanded
                (
                  child: ListView.builder
                  (
                    scrollDirection: Axis.horizontal,
                    itemCount: exerciseData.tags.items.length,
                    itemBuilder: (context, index)
                    {
                      final TagData tag = exerciseData.tags.items.reversed.toList()[index];
                      return Padding
                      (
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ExerciseTagDesign(tagData: tag, tagTitle: tag.title,),
                      ); 
                    }
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class PlaceHolderCard extends StatelessWidget 
{
  final VoidCallback onPlaceholderTap;

  const PlaceHolderCard
  ({
    super.key,
    required this.onPlaceholderTap
  });

  @override
  Widget build(BuildContext context) 
  {
    return Padding
    (
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GestureDetector
      (
        onTap: () => onPlaceholderTap(),
        child: SvgPicture.asset('assets/ui/tab_exercise/placeholder_card.svg')
      )
    );
  }
}

class SubtitleClipper extends CustomClipper<Path>
{
  @override Path getClip(Size size) 
  {
    return Path()
    ..moveTo(0, 0)
    ..lineTo(size.width-size.height, 0)
    ..lineTo(size.width, size.height)
    ..lineTo(0, size.height)
    ..close(); 
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) 
  => false;
}