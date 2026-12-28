PROGRAM SequentialStart
VAR_INPUT
  PB1, PB2 : BOOL;            (* start, stop *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;      (* the four breakers *)
END_VAR
VAR
  Run    : BOOL;
  Step   : INT;
  StepT  : TON;
END_VAR

Run := (PB1 OR Run) AND NOT PB2;

(* The timer is called every scan and restarts itself *)
StepT(IN := Run AND NOT StepT.Q, PT := T#3s);

IF NOT Run THEN
  Step := 0;
ELSIF StepT.Q AND Step < 3 THEN
  Step := Step + 1;
END_IF;

L1 := Run;
L2 := Run AND Step >= 1;
L3 := Run AND Step >= 2;
L4 := Run AND Step >= 3;

END_PROGRAM
