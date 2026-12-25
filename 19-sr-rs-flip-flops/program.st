(* ==============================================================
   Lesson 19 · SR and RS
   Idea: up through an SR block, down through an RS block: when both commands arrive you know which one wins
   ============================================================== *)
PROGRAM Latches
VAR_INPUT
  BtnOpen, BtnClose : BOOL;
  LsOpen, LsClosed  : BOOL;
  Beam : BOOL;
END_VAR
VAR_OUTPUT
  MotUp, MotDown, Beacon : BOOL;
END_VAR
VAR
  Up   : SR;   (* SET wins: an open command is enough *)
  Down : RS;   (* RESET wins: safety beats closing *)
END_VAR

(* 1. Opening wins even with CLOSE pressed too *)
Up(S1 := BtnOpen, R := LsOpen OR BtnClose);

(* 2. Closing always stops at the beam, the limit or OPEN *)
Down(S := BtnClose, R1 := LsClosed OR Beam OR BtnOpen);

(* 3. Interlock on the outputs *)
MotUp := Up.Q1;
MotDown := Down.Q1 AND NOT Up.Q1;
Beacon := MotUp OR MotDown;

END_PROGRAM
