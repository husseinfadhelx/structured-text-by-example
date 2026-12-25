(* ==============================================================
   Lesson 30 · ST on every platform
   Idea: a program with no vendor quirks is easy to move: see the SCL panel for the Siemens version
   ============================================================== *)
PROGRAM Portable
VAR_INPUT
  Start, Stop, PE, Tall : BOOL;
END_VAR
VAR_OUTPUT
  Belt, Pusher, Lamp : BOOL;
END_VAR
VAR
  Arrive : R_TRIG;
  Push   : TP;
  Jam    : TON;
END_VAR

(* 1. IEC 61131-3 only: no vendor extensions, so little changes between tools *)
Belt := (Start OR Belt) AND NOT Stop AND NOT Jam.Q;

Arrive(CLK := PE);
Push(IN := Arrive.Q AND Tall, PT := T#600ms);
Pusher := Push.Q;

(* 2. A jam: a box stays at the sensor for 6 s *)
Jam(IN := PE AND Belt, PT := T#6s);
Lamp := Jam.Q;

END_PROGRAM
