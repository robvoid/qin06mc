BEGIN ~q6mc_l1~

IF WEIGHT #0 ~True()~ THEN BEGIN sand2_greeting
  SAY @34
  IF ~~ THEN REPLY @35 GOTO sand2_who
  IF ~~ THEN REPLY @36 GOTO sand2_what
  IF ~~ THEN REPLY @37 GOTO sand2_rules
  IF ~~ THEN REPLY @38 GOTO sand2_boss_info
  IF ~~ THEN REPLY @294 GOTO sand2_reward_ask
  IF ~~ THEN REPLY @39 EXIT
END

IF ~~ THEN BEGIN sand2_who
  SAY @40
  IF ~~ THEN REPLY @41 GOTO sand2_greeting
END

IF ~~ THEN BEGIN sand2_what
  SAY @42
  IF ~~ THEN REPLY @41 GOTO sand2_greeting
END

IF ~~ THEN BEGIN sand2_rules
  SAY @43
  IF ~~ THEN REPLY @41 GOTO sand2_greeting
END

IF ~~ THEN BEGIN sand2_boss_info
  SAY @44
  IF ~~ THEN REPLY @45 DO ~
ActionOverride(Player1,ApplySpellRES("q6mc00",Player1)) 
CreateCreature("q6mc_b",[1235.1128],0) 
SetGlobalTimer("q6mc_bosstime","GLOBAL",180)
DestroySelf()
ActionOverride(PartySlot1,LeaveAreaLUA("AR1402","",[1130.1023],W))
ActionOverride(PartySlot2,LeaveAreaLUA("AR1402","",[1305.1014],W))
ActionOverride(PartySlot3,LeaveAreaLUA("AR1402","",[1415.1123],W))
ActionOverride(PartySlot4,LeaveAreaLUA("AR1402","",[1072.1137],SW))
ActionOverride(PartySlot5,LeaveAreaLUA("AR1402","",[1323.1220],SW))
ActionOverride(PartySlot6,LeaveAreaLUA("AR1402","",[1150.1227],SW))~ EXIT
  IF ~~ THEN REPLY @46 GOTO sand2_greeting
END

IF ~~ THEN BEGIN sand2_reward_ask
  SAY @286
  IF ~PartyHasItem("sw1h30") PartyHasItem("sw1h25")~ THEN GOTO sand2_reward_give
  IF ~!PartyHasItem("sw1h30") !PartyHasItem("sw1h25")~ THEN GOTO sand2_reward_nogive
  IF ~PartyHasItem("sw1h30") !PartyHasItem("sw1h25")~ THEN GOTO sand2_reward_missing
  IF ~!PartyHasItem("sw1h30") PartyHasItem("sw1h25")~ THEN GOTO sand2_reward_missing
END

IF ~~ THEN BEGIN sand2_reward_missing
  SAY @295
  IF ~~ THEN REPLY @296 GOTO sand2_greeting
END

IF ~~ THEN BEGIN sand2_reward_give
  SAY @287
  IF ~~ THEN REPLY @288 DO ~
      TakePartyItemNum("sw1h30",1)
      TakePartyItemNum("sw1h25",1)
      DestroyItem("sw1h30")
      DestroyItem("sw1h25")
      GiveItemCreate("q6mc_IC",Player1,1,0,0)
    ~ EXIT
  IF ~~ THEN REPLY @289 GOTO sand2_greeting
END

IF ~~ THEN BEGIN sand2_reward_nogive
  SAY @290
  IF ~~ THEN REPLY @291 GOTO sand2_greeting
END