(* ==============================================================
   Lesson 25 · The state machine pattern
   Idea: a batch that cannot hang: each step has an exit and a watchdog, and STOP returns it to the start from anywhere
   ============================================================== *)
PROGRAM BatchSeq
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump, Valve, Lamp, HiAlm : BOOL;
END_VAR
VAR
  Step    : INT := 0;    (* 0 ready, 1 fill, 2 mix, 3 drain, 4 done *)
  StepT   : TON;         (* time in the current step *)
  Last    : INT;
  Batches : INT;
  Stuck   : BOOL;
END_VAR

(* 1. The timer restarts with every new step *)
StepT(IN := Step = Last AND Step <> 0, PT := T#20s);
Last := Step;

(* 2. Transitions: one exit condition per step *)
CASE Step OF
  0: IF Start THEN Step := 1; END_IF;
  1: IF Level >= 80.0 THEN Step := 2; END_IF;
  2: IF StepT.ET >= T#3s THEN Step := 3; END_IF;
  3: IF Level <= 20.0 THEN Step := 4; END_IF;
  4: Batches := Batches + 1; Step := 0;
END_CASE;

(* 3. The guard: a step longer than 20 s means a fault *)
IF StepT.Q THEN Stuck := TRUE; Step := 0; END_IF;
IF Stop THEN Step := 0; END_IF;
IF Start THEN Stuck := FALSE; END_IF;

Pump := Step = 1;
Valve := Step = 3;
Lamp := Step <> 0;
HiAlm := Stuck;

END_PROGRAM
