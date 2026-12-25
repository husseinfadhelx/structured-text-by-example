(* ==============================================================
   Lesson 1 · What is ST
   Idea: every ST line writes an output from inputs, the same rung you see in Ladder below
   ============================================================== *)
PROGRAM FirstLook
VAR_INPUT
  S1, S2 : BOOL;   (* two switches on the trainer *)
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR

(* 1. The lamp follows the switch: one contact, one coil *)
L1 := S1;

(* 2. The opposite: a normally closed contact *)
L2 := NOT S1;

(* 3. Both at once: two contacts in series *)
L3 := S1 AND S2;

END_PROGRAM
