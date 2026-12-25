(* ==============================================================
   Lesson 13 · CASE and a state machine
   Idea: a traffic light: each state knows its outputs and the condition that moves it on
   ============================================================== *)
PROGRAM TrafficCycle
VAR_INPUT
  PedBtn : BOOL;
  Night  : BOOL;
END_VAR
VAR_OUTPUT
  Red, Amber, Green, Walk : BOOL;
END_VAR
VAR
  State : INT := 0;   (* 0 green, 1 amber, 2 red, 3 red and amber *)
  T     : TON;        (* one timer for each state's time *)
  Limit : TIME;
END_VAR

(* 1. How long each state lasts *)
CASE State OF
  0: Limit := T#5s;
  1: Limit := T#2s;
  2: Limit := T#5s;
  3: Limit := T#1s;
END_CASE;

(* 2. When time is up: next state, timer restarts *)
T(IN := NOT T.Q, PT := Limit);
IF T.Q THEN
  State := State + 1;
  IF State > 3 THEN State := 0; END_IF;
END_IF;

(* 3. Outputs from the state *)
Green := State = 0;
Amber := State = 1 OR State = 3;
Red := State = 2 OR State = 3;
Walk := State = 2;

END_PROGRAM
