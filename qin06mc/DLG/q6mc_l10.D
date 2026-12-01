BEGIN ~q6mc_l10~

IF WEIGHT #0 ~True()~ THEN BEGIN sand_release
  SAY @63
  IF ~~ THEN REPLY @64 GOTO sand_continue1
END

IF ~~ THEN BEGIN sand_continue1
  SAY @65
  IF ~~ THEN REPLY @66 GOTO sand_continue2
END

IF ~~ THEN BEGIN sand_continue2
  SAY @67
  IF ~~ THEN REPLY @68 GOTO sand_continue3
END

IF ~~ THEN BEGIN sand_continue3
  SAY @69
  IF ~~ THEN REPLY @70 DO ~
ActionOverride(Myself,Enemy())
ActionOverride(Myself,ApplySpellRES("q6mcl0",Myself)) 
ActionOverride(Myself,LeaveAreaLUA("AR1402","",[1235.1128],W))
ActionOverride(PartySlot1,LeaveAreaLUA("AR1402","",[1130.1023],W))
ActionOverride(PartySlot2,LeaveAreaLUA("AR1402","",[1305.1014],W))
ActionOverride(PartySlot3,LeaveAreaLUA("AR1402","",[1415.1123],W))
ActionOverride(PartySlot4,LeaveAreaLUA("AR1402","",[1072.1137],SW))
ActionOverride(PartySlot5,LeaveAreaLUA("AR1402","",[1323.1220],SW))
ActionOverride(PartySlot6,LeaveAreaLUA("AR1402","",[1150.1227],SW))~ EXIT
  IF ~~ THEN REPLY @71 EXIT
  IF ~~ THEN REPLY @72 GOTO sand_farewell
END

IF ~~ THEN BEGIN sand_farewell
  SAY @73
  IF ~~ THEN REPLY @74 DO ~ActionOverride(Myself,DestroySelf())~ EXIT
END