(* ==============================================================
   Lesson 23 · Structs and enums
   Idea: door states with names instead of numbers: that is what an enum reads like; constants stand in for it here
   ============================================================== *)
PROGRAM DoorStates
VAR_INPUT
  BtnOpen, BtnClose : BOOL;
  LsOpen, LsClosed  : BOOL;
  Beam : BOOL;
END_VAR
VAR_OUTPUT
  MotUp, MotDown, Beacon : BOOL;
END_VAR
VAR
  (* TYPE E_Door : (CLOSED, OPENING, OPENED, CLOSING); END_TYPE *)
  CLOSED  : INT := 0;
  OPENING : INT := 1;
  OPENED  : INT := 2;
  CLOSING : INT := 3;
  State   : INT := 0;
END_VAR

(* 1. Each move reads like a sentence: from CLOSING to OPENING if the beam is broken *)
IF State = CLOSED AND BtnOpen THEN State := OPENING; END_IF;
IF State = OPENING AND LsOpen THEN State := OPENED; END_IF;
IF State = OPENED AND BtnClose THEN State := CLOSING; END_IF;
IF State = CLOSING AND LsClosed THEN State := CLOSED; END_IF;
IF State = CLOSING AND (Beam OR BtnOpen) THEN State := OPENING; END_IF;

(* 2. Outputs from the state name *)
MotUp := State = OPENING;
MotDown := State = CLOSING;
Beacon := State = OPENING OR State = CLOSING;

END_PROGRAM
