(* ==============================================================
   Lesson 29 · Motors and valves in practice
   Idea: a complete star-delta starter: permissive, interlock, a changeover gap and a latched fault
   ============================================================== *)
PROGRAM StarDeltaPro
VAR_INPUT
  Start, Stop, Trip : BOOL;
END_VAR
VAR_OUTPUT
  KMain, KStar, KDelta, Fault : BOOL;
END_VAR
VAR
  Permit  : BOOL;
  Run     : BOOL;
  StarTmr   : TON;     (* time in star *)
  GapT    : TON;     (* 100 ms gap between star and delta *)
  FaultL  : BOOL;
END_VAR

(* 1. Permissive: no fault, no overload *)
Permit := NOT Trip AND NOT FaultL;

(* 2. The command *)
Run := (Start OR Run) AND NOT Stop AND Permit;

(* 3. Star for 5 s, then a gap, then delta *)
StarTmr(IN := Run, PT := T#5s);
GapT(IN := StarTmr.Q, PT := T#100ms);

KMain := Run;
KStar := Run AND NOT StarTmr.Q AND NOT KDelta;
KDelta := Run AND GapT.Q AND NOT KStar;

(* 4. The fault latches until STOP with the cause gone *)
IF Trip THEN FaultL := TRUE; END_IF;
IF Stop AND NOT Trip THEN FaultL := FALSE; END_IF;
Fault := FaultL;

END_PROGRAM
