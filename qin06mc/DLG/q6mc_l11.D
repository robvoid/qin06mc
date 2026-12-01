
BEGIN ~q6mc_l11~

IF WEIGHT #0 ~True()~ THEN BEGIN sword_start
  SAY @75
  IF ~~ THEN REPLY @76 GOTO sword_ask1
END

IF ~~ THEN BEGIN sword_ask1
  SAY @77
  IF ~~ THEN REPLY @78 GOTO sword_answer1
END

IF ~~ THEN BEGIN sword_answer1
  SAY @79
  IF ~~ THEN REPLY @80 GOTO sword_ask2
END

IF ~~ THEN BEGIN sword_ask2
  SAY @81
  IF ~~ THEN REPLY @82 GOTO sword_offer
END

IF ~~ THEN BEGIN sword_offer
  SAY @83
  IF ~~ THEN REPLY @84 
DO ~GiveItemCreate("q6mc_IB",Player1,1,0,0)~
GOTO sword_give
END

IF ~~ THEN BEGIN sword_give
  SAY @85
  IF ~~ THEN REPLY @86 DO ~
DisplayStringHead(LastTalkedToBy(),@87)
ActionOverride(Myself,DestroySelf())~ EXIT
END


