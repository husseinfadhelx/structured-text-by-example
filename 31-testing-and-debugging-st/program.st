(* ==============================================================
   Lesson 31 · Testing and debugging
   Idea: this program has a deliberate bug: find it with the simulation and the watch table before it reaches site
   ============================================================== *)
PROGRAM FindTheBug
VAR_INPUT
  BtnOpen, BtnClose : BOOL;
  LsOpen, LsClosed  : BOOL;
  Beam : BOOL;
END_VAR
VAR_OUTPUT
  MotUp, MotDown, Beacon : BOOL;
END_VAR
VAR
  Warn : TON;
END_VAR

(* 1. One second of warning before any movement *)
Warn(IN := BtnOpen OR BtnClose OR MotUp OR MotDown, PT := T#1s);
Beacon := BtnOpen OR BtnClose OR MotUp OR MotDown;

(* 2. Up *)
MotUp := ((BtnOpen AND Warn.Q) OR MotUp) AND NOT LsOpen AND NOT MotDown;

(* 3. Down: a safety condition is missing here *)
MotDown := ((BtnClose AND Warn.Q) OR MotDown) AND NOT LsClosed AND NOT MotUp;

END_PROGRAM
