(* ==============================================================
   Lesson 22 · Arrays
   Idea: a moving average of four readings: what an array and a loop do, written here with four variables
   ============================================================== *)
PROGRAM MovingAvg
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  Valve : BOOL;
END_VAR
VAR
  (* Smp1 to Smp4 stand in for Samples : ARRAY[1..4] OF REAL *)
  Smp1, Smp2, Smp3, Smp4 : REAL;
  Avg   : REAL;
  Tick  : TON;
END_VAR

(* 1. One sample every half second *)
Tick(IN := NOT Tick.Q, PT := T#500ms);
IF Tick.Q THEN
  (* 2. Shift: the oldest drops out, the newest comes in *)
  Smp4 := Smp3;
  Smp3 := Smp2;
  Smp2 := Smp1;
  Smp1 := Level;
END_IF;

(* 3. The average: with an array this is a FOR loop over 1 to 4 *)
Avg := (Smp1 + Smp2 + Smp3 + Smp4) / 4.0;

(* 4. Decide on the average, not on the raw reading *)
Pump := (Start OR Pump) AND NOT Stop AND Avg < 70.0;
Valve := NOT Pump AND Avg > 40.0;

END_PROGRAM
