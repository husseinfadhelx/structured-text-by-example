(* ==============================================================
   Lesson 32 · Style guide
   Idea: names that explain themselves, constants instead of magic numbers, and comments that say why, not what
   ============================================================== *)
PROGRAM PedCrossing
VAR_INPUT
  PedBtn : BOOL;
  Night  : BOOL;
END_VAR
VAR_OUTPUT
  Red, Amber, Green, Walk : BOOL;
END_VAR
VAR
  (* constants in one place: change them here only *)
  tMinGreen : TIME := T#6s;
  tAmber    : TIME := T#2s;
  tWalk     : TIME := T#5s;
  (* state and timers *)
  bRequest   : BOOL;
  iStep      : INT;
  fbGreenMin : TON;
  fbAmber    : TON;
  fbWalk     : TON;
END_VAR

(* latch the request: the button is momentary and people do not keep holding it *)
IF PedBtn THEN bRequest := TRUE; END_IF;

(* a minimum green protects traffic from constant changes *)
fbGreenMin(IN := iStep = 0, PT := tMinGreen);
fbAmber(IN := iStep = 1, PT := tAmber);
fbWalk(IN := iStep = 2, PT := tWalk);

IF iStep = 0 AND bRequest AND fbGreenMin.Q AND NOT Night THEN iStep := 1; END_IF;
IF iStep = 1 AND fbAmber.Q THEN iStep := 2; bRequest := FALSE; END_IF;
IF iStep = 2 AND fbWalk.Q THEN iStep := 0; END_IF;

Green := iStep = 0;
Amber := iStep = 1;
Red := iStep = 2;
Walk := iStep = 2;

END_PROGRAM
