(* ==============================================================
   Lesson 24 · References and pointers
   Idea: pick the target by a number instead of a pointer: one command goes to the lamp that Index selects
   ============================================================== *)
PROGRAM SelectNotPoint
VAR_INPUT
  S1, S2 : BOOL;     (* target number in binary: 0 to 3 *)
  S4     : BOOL;     (* the command itself *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR
VAR
  Index : INT;
END_VAR

(* 1. Index from two switches *)
Index := 0;
IF S1 THEN Index := Index + 1; END_IF;
IF S2 THEN Index := Index + 2; END_IF;

(* 2. Instead of a pointer to a lamp: CASE routes the command to the right target only *)
L1 := FALSE; L2 := FALSE; L3 := FALSE; L4 := FALSE;
CASE Index OF
  0: L1 := S4;
  1: L2 := S4;
  2: L3 := S4;
  3: L4 := S4;
END_CASE;

END_PROGRAM
