(* ==============================================================
   Lesson 9 · Assignment and arithmetic
   Idea: := writes the value, multiplication comes before addition, and INT division drops the fraction
   ============================================================== *)
PROGRAM Arithmetic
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
  Litres   : REAL;
  Last     : REAL;
  Rate     : REAL;        (* litres per minute *)
  IntHalf  : INT;
  RealHalf : REAL;
  NoParens : REAL;
  Parens   : REAL;
END_VAR

(* 1. The tank holds 2500 litres *)
Litres := Level / 100.0 * 2500.0;

(* 2. Fill rate: the change between two scans times 1200 scans a minute *)
Rate := (Litres - Last) * 1200.0;
Last := Litres;

(* 3. Division: INT drops the fraction, REAL keeps it *)
IntHalf := 7 / 2;
RealHalf := 7.0 / 2.0;

(* 4. Precedence: multiplication first unless you use brackets *)
NoParens := 2.0 + 3.0 * 4.0;
Parens := (2.0 + 3.0) * 4.0;

Pump := (Start OR Pump) AND NOT Stop AND Litres < 2200.0;
Lamp := Rate > 100.0;

END_PROGRAM
