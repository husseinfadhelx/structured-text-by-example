(* ==============================================================
   Lesson 5 · Data types
   Idea: each value has its type: BOOL for on/off, REAL for measurements, DINT for counting, TIME for durations
   ============================================================== *)
PROGRAM TypesTour
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;          (* REAL: an analogue reading with decimals *)
END_VAR
VAR_OUTPUT
  Pump : BOOL;           (* BOOL: on or off *)
  Lamp : BOOL;
END_VAR
VAR
  Counter : DINT;        (* DINT: it accumulates, so never INT *)
  Step    : INT;         (* INT: a small step number *)
  Bar     : REAL;
  Delay   : TIME := T#2s;   (* TIME: a duration written as T# *)
  OnTmr   : TON;
END_VAR

(* 1. A DINT scan counter *)
Counter := Counter + 1;

(* 2. Level converted to a 0 to 16 bar pressure *)
Bar := Level * 0.16;

(* 3. INT keeps the whole part only *)
Step := Bar;

Pump := (Start OR Pump) AND NOT Stop AND Level < 90.0;

(* 4. A timer takes a TIME value *)
OnTmr(IN := Pump, PT := Delay);
Lamp := OnTmr.Q;

END_PROGRAM
