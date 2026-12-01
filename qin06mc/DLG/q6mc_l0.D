BEGIN ~q6mc_l0~

IF WEIGHT #0 ~True()~ THEN BEGIN transport_offer
  SAY @30
  IF ~~ THEN REPLY @31 DO ~
ActionOverride(Player1,Wait(1))
ActionOverride(Player2,Wait(1))
ActionOverride(Player3,Wait(1))
ActionOverride(Player4,Wait(1))
ActionOverride(Player5,Wait(1))
ActionOverride(Player6,Wait(1))
ActionOverride(Player1,LeaveAreaLUAPanic("AR1402","",[1130.1023],W))
ActionOverride(Player1,LeaveAreaLUA("AR1402","",[1130.1023],W))
ActionOverride(Player2,LeaveAreaLUA("AR1402","",[1305.1014],W))
ActionOverride(Player3,LeaveAreaLUA("AR1402","",[1415.1123],W))
ActionOverride(Player4,LeaveAreaLUA("AR1402","",[1072.1137],SW))
ActionOverride(Player5,LeaveAreaLUA("AR1402","",[1323.1220],SW))
ActionOverride(Player6,LeaveAreaLUA("AR1402","",[1150.1227],SW))~ 
EXIT
  IF ~~ THEN REPLY @32 EXIT
END



