(* ==============================================================
   الدرس 29 · المحركات والصمامات عملياً
   الفكرة: بادئ نجمة/دلتا كامل: سماحية، حماية متبادلة، فترة انتقال، وعطل ممسوك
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
  StarTmr   : TON;     (* زمن النجمة *)
  GapT    : TON;     (* فجوة 100ms بين النجمة والدلتا *)
  FaultL  : BOOL;
END_VAR

(* 1. السماحية: لا عطل ولا حمل زائد *)
Permit := NOT Trip AND NOT FaultL;

(* 2. الأمر *)
Run := (Start OR Run) AND NOT Stop AND Permit;

(* 3. النجمة 5 ثوانٍ، ثم فجوة، ثم الدلتا *)
StarTmr(IN := Run, PT := T#5s);
GapT(IN := StarTmr.Q, PT := T#100ms);

KMain := Run;
KStar := Run AND NOT StarTmr.Q AND NOT KDelta;
KDelta := Run AND GapT.Q AND NOT KStar;

(* 4. العطل يُمسك حتى STOP مع زوال السبب *)
IF Trip THEN FaultL := TRUE; END_IF;
IF Stop AND NOT Trip THEN FaultL := FALSE; END_IF;
Fault := FaultL;

END_PROGRAM
