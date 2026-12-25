(* ==============================================================
   Lesson 14 · The FOR loop
   Idea: the whole loop runs inside one scan, so its size counts against scan time and the watchdog
   ============================================================== *)
PROGRAM ForLoop
VAR_INPUT
  S1, S2 : BOOL;   (* make the loop longer *)
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Steps : INT;
  i     : INT;
  Sum   : DINT;
  Evens : INT;
END_VAR

(* 1. Loop length from the switches: 10, 100 or 1000 *)
Steps := 10;
IF S1 THEN Steps := 100; END_IF;
IF S2 THEN Steps := 1000; END_IF;

(* 2. The loop starts from zero every scan *)
Sum := 0;
Evens := 0;
FOR i := 1 TO Steps DO
  Sum := Sum + i;
  IF i MOD 2 = 0 THEN Evens := Evens + 1; END_IF;
END_FOR;

(* 3. The result is ready in the same scan *)
L1 := Sum = 55;
L2 := Sum = 5050;
L3 := Sum = 500500;

END_PROGRAM
