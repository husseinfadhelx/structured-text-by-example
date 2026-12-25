(* ==============================================================
   Lesson 15 · The WHILE loop
   Idea: WHILE repeats until its condition fails, so it needs a guard that guarantees it ends
   ============================================================== *)
PROGRAM WhileBounded
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump : BOOL;
  Lamp : BOOL;
END_VAR
VAR
  Room  : REAL;
  Shots : INT;    (* how many 7.5% doses still fit *)
  Guard : INT;    (* the guard: an upper limit on loops *)
END_VAR

(* 1. Start from the current level every scan *)
Room := Level;
Shots := 0;
Guard := 0;

(* 2. Add doses up to 95%; the guard stops an endless loop *)
WHILE Room + 7.5 <= 95.0 AND Guard < 50 DO
  Room := Room + 7.5;
  Shots := Shots + 1;
  Guard := Guard + 1;
END_WHILE;

Pump := (Start OR Pump) AND NOT Stop AND Shots > 0;
Lamp := Shots <= 2;

END_PROGRAM
