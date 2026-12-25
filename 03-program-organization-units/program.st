(* ==============================================================
   Lesson 3 · Program organization units
   Idea: one TON type, two instances, each with its own memory
   ============================================================== *)
PROGRAM TwoInstances
VAR_INPUT
  S1, S2 : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2 : BOOL;
END_VAR
VAR
  T1 : TON;   (* first instance of the TON block *)
  T2 : TON;   (* second instance: same type, separate memory *)
END_VAR

(* 1. Instance T1 counts 2 s while S1 is on *)
T1(IN := S1, PT := T#2s);
L1 := T1.Q;

(* 2. Instance T2 counts 4 s while S2 is on *)
T2(IN := S2, PT := T#4s);
L2 := T2.Q;

END_PROGRAM
