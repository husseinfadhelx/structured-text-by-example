(* ==============================================================
   Lesson 6 · Declaring variables
   Idea: VAR_INPUT is read-only, VAR_OUTPUT goes to the process, VAR is internal memory with a starting value
   ============================================================== *)
PROGRAM Declarations
(* 1. Inputs: they come from sensors and buttons *)
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  PE    : BOOL;   (* photo-eye at the pusher *)
  Tall  : BOOL;   (* height sensor *)
END_VAR
(* 2. Outputs: they drive the motor, the pusher and the lamp *)
VAR_OUTPUT
  Belt   : BOOL;
  Pusher : BOOL;
  Lamp   : BOOL;
END_VAR
(* 3. Internal memory with a starting value *)
VAR
  Target : INT := 3;     (* how many tall boxes to reject, then stop *)
  Push   : TP;
  Edge   : R_TRIG;
  Done   : CTU;
END_VAR

Belt := (Start OR Belt) AND NOT Stop AND NOT Done.Q;

Edge(CLK := PE AND Tall);
Push(IN := Edge.Q, PT := T#600ms);
Pusher := Push.Q;

Done(CU := Edge.Q, R := Start, PV := Target);
Lamp := Done.Q;

END_PROGRAM
