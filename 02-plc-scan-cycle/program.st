(* ==============================================================
   Lesson 2 · The scan cycle
   Idea: the program runs top to bottom every scan, and the last line to write an output wins
   ============================================================== *)
PROGRAM ScanDemo
VAR_INPUT
  S1, S2 : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Scans : DINT;    (* goes up by one every scan *)
  Phase : INT;
END_VAR

(* 1. Scan counter: how many times the program ran *)
Scans := Scans + 1;

(* 2. Two lines write L1: the second always wins *)
L1 := S1;
L1 := S2;

(* 3. A blink counted in scans: 10 scans on, 10 off *)
Phase := Scans MOD 20;
L2 := Phase < 10;

(* 4. L3 reads L1 after it was written in this same scan *)
L3 := L1;

END_PROGRAM
