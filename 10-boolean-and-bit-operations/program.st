(* ==============================================================
   Lesson 10 · Boolean logic
   Idea: a 2-out-of-3 vote as in safety systems, and a mismatch found with XOR
   ============================================================== *)
PROGRAM BoolLogic
VAR_INPUT
  S1, S2, S3 : BOOL;   (* three sensors measuring the same thing *)
  S4 : BOOL;           (* maintenance bypass *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR

(* 1. 2-out-of-3 vote: any two sensors agree *)
L1 := (S1 AND S2) OR (S1 AND S3) OR (S2 AND S3);

(* 2. Two sensors disagree: XOR is TRUE when they differ *)
L2 := S1 XOR S2;

(* 3. All of them on *)
L3 := S1 AND S2 AND S3;

(* 4. Safety trip: all agree and no bypass *)
L4 := L1 AND NOT S4;

END_PROGRAM
