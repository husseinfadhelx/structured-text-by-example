(* ==============================================================
   Lesson 11 · Standard functions
   Idea: ABS for deviation, SQRT for flow, MIN and MAX to track peaks, LIMIT to clamp a command
   ============================================================== *)
PROGRAM StdFunctions
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  Valve : BOOL;
  Lamp  : BOOL;
END_VAR
VAR
  SetPoint : REAL := 50.0;
  Error    : REAL;
  AbsError : REAL;
  Flow     : REAL;
  Peak     : REAL;
  Lowest   : REAL := 100.0;
  Command  : REAL;
END_VAR

(* 1. ABS: how far from the target, either side *)
Error := SetPoint - Level;
AbsError := ABS(Error);

(* 2. SQRT: flow through an orifice follows the square root of head *)
Flow := 12.0 * SQRT(Level);

(* 3. MAX and MIN: highest and lowest level since start *)
Peak := MAX(Peak, Level);
Lowest := MIN(Lowest, Level);

(* 4. LIMIT: a command clamped to 0 to 100 *)
Command := LIMIT(0.0, Error * 4.0, 100.0);

Pump := (Start OR Pump) AND NOT Stop AND Command > 0.0;
Valve := Level > SetPoint + 15.0;
Lamp := AbsError < 5.0;

END_PROGRAM
