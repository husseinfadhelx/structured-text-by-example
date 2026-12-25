(* ==============================================================
   Lesson 12 · IF, ELSIF and ELSE
   Idea: a priority selector: the first true condition wins and the rest are skipped
   ============================================================== *)
PROGRAM Priority
VAR_INPUT
  S1, S2, S3, S4 : BOOL;   (* S4 is the highest priority, S1 the lowest *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR
VAR
  Level : INT;   (* number of the highest active request *)
END_VAR

(* 1. The first true condition from the top sets Level *)
IF S4 THEN
  Level := 4;
ELSIF S3 THEN
  Level := 3;
ELSIF S2 THEN
  Level := 2;
ELSIF S1 THEN
  Level := 1;
ELSE
  Level := 0;   (* no request *)
END_IF;

(* 2. Exactly one lamp lights: the winner *)
L1 := Level = 1;
L2 := Level = 2;
L3 := Level = 3;
L4 := Level = 4;

END_PROGRAM
