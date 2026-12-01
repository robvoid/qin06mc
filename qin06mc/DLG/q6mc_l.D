BEGIN ~q6mc_l~

IF WEIGHT #0 ~True()~ THEN BEGIN q6mc_first_meet
  SAY @0
  IF ~~ THEN REPLY @1 GOTO q6mc_intro
  IF ~~ THEN REPLY @2 EXIT
  IF ~~ THEN REPLY @191 DO ~
ActionOverride(Player1,ApplySpellRES("q6mc00",Player1)) 
CreateCreature("q6mc_a",[1235.1128],0) 
SetGlobalTimer("q6mc_bosstime","GLOBAL",180)
DestroySelf()
ActionOverride(PartySlot1,LeaveAreaLUA("AR1402","",[1130.1023],W))
ActionOverride(PartySlot2,LeaveAreaLUA("AR1402","",[1305.1014],W))
ActionOverride(PartySlot3,LeaveAreaLUA("AR1402","",[1415.1123],W))
ActionOverride(PartySlot4,LeaveAreaLUA("AR1402","",[1072.1137],SW))
ActionOverride(PartySlot5,LeaveAreaLUA("AR1402","",[1323.1220],SW))
ActionOverride(PartySlot6,LeaveAreaLUA("AR1402","",[1150.1227],SW))~ EXIT
END

IF ~~ THEN BEGIN q6mc_intro
  SAY @3
  IF ~~ THEN REPLY @4 GOTO q6mc_help
  IF ~~ THEN REPLY @5 EXIT
END

IF ~~ THEN BEGIN q6mc_help
  SAY @6
  IF ~~ THEN REPLY @7 GOTO q6mc_explain
  IF ~~ THEN REPLY @8 EXIT
END

IF ~~ THEN BEGIN q6mc_explain
  SAY @9
  IF ~~ THEN REPLY @10 GOTO q6mc_release
  IF ~~ THEN REPLY @11 EXIT
END

IF ~~ THEN BEGIN q6mc_release
  SAY @12
  IF ~~ THEN REPLY @13 GOTO q6mc_mystery
  IF ~~ THEN REPLY @14 EXIT
END

IF ~~ THEN BEGIN q6mc_mystery
  SAY @15
  IF ~~ THEN REPLY @16 GOTO q6mc_prepare
  IF ~~ THEN REPLY @17 EXIT
END

IF ~~ THEN BEGIN q6mc_prepare
  SAY @18
  IF ~~ THEN REPLY @19 GOTO q6mc_power
  IF ~~ THEN REPLY @20 EXIT
END

IF ~~ THEN BEGIN q6mc_power
  SAY @21
  IF ~~ THEN REPLY @22 GOTO q6mc_ready
  IF ~~ THEN REPLY @23 EXIT
END

IF ~~ THEN BEGIN q6mc_ready
  SAY @24
  IF ~~ THEN REPLY @25 GOTO q6mc_firstboss_info
  IF ~~ THEN REPLY @26 EXIT
END

IF ~~ THEN BEGIN q6mc_firstboss_info
  SAY @27
IF ~~ THEN REPLY @28 DO ~
ActionOverride(Player1,ApplySpellRES("q6mc00",Player1)) 
CreateCreature("q6mc_a",[1235.1128],0) 
SetGlobalTimer("q6mc_bosstime","GLOBAL",180)
DestroySelf()
ActionOverride(PartySlot1,LeaveAreaLUA("AR1402","",[1130.1023],W))
ActionOverride(PartySlot2,LeaveAreaLUA("AR1402","",[1305.1014],W))
ActionOverride(PartySlot3,LeaveAreaLUA("AR1402","",[1415.1123],W))
ActionOverride(PartySlot4,LeaveAreaLUA("AR1402","",[1072.1137],SW))
ActionOverride(PartySlot5,LeaveAreaLUA("AR1402","",[1323.1220],SW))
ActionOverride(PartySlot6,LeaveAreaLUA("AR1402","",[1150.1227],SW))~ EXIT
  IF ~~ THEN REPLY @29 EXIT
END


