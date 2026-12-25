(* ==============================================================
   Lesson 33 · Final project
   Idea: a complete station: a state machine, a batch counter, a latched alarm and a safe stop from any step
   ============================================================== *)
PROGRAM TankStation
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
  LSH   : BOOL;     (* independent high-level safety switch *)
  LSL   : BOOL;
END_VAR
VAR_OUTPUT
  Pump, Valve, Lamp, HiAlm : BOOL;
END_VAR
VAR
  Step     : INT := 0;    (* 0 ready, 1 fill, 2 settle, 3 drain, 4 complete *)
  SettleT  : TON;
  StepT    : TON;
  Last     : INT;
  Batches  : CTU;
  Next     : R_TRIG;
  Trip     : BOOL;
  Target   : INT := 3;    (* batches per shift *)
END_VAR

(* 1. Safety first: LSH or a stuck step stops everything *)
StepT(IN := Step = Last AND Step <> 0, PT := T#25s);
Last := Step;
IF LSH OR StepT.Q THEN Trip := TRUE; END_IF;
IF Stop THEN Trip := FALSE; Step := 0; END_IF;

(* 2. The sequence *)
SettleT(IN := Step = 2, PT := T#3s);
CASE Step OF
  0: IF Start AND NOT Trip AND NOT Batches.Q THEN Step := 1; END_IF;
  1: IF Level >= 80.0 THEN Step := 2; END_IF;
  2: IF SettleT.Q THEN Step := 3; END_IF;
  3: IF LSL OR Level <= 12.0 THEN Step := 4; END_IF;
  4: IF Batches.Q THEN Step := 0; ELSE Step := 1; END_IF;
END_CASE;
IF Trip THEN Step := 0; END_IF;

(* 3. Count complete batches; a fresh START begins a new shift *)
Next(CLK := Step = 4);
Batches(CU := Next.Q, R := Start AND Step = 0 AND Batches.Q, PV := Target);

(* 4. Outputs *)
Pump := Step = 1;
Valve := Step = 3;
Lamp := Batches.Q;
HiAlm := Trip;

END_PROGRAM
