(* ==============================================================
   Lesson 18 · Counters
   Idea: CTU counts the boxes going past; CTD counts down what is left of the order, then stops the belt
   ============================================================== *)
PROGRAM BoxCount
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  PE    : BOOL;
  Tall  : BOOL;
END_VAR
VAR_OUTPUT
  Belt   : BOOL;
  Pusher : BOOL;
  Lamp   : BOOL;
END_VAR
VAR
  Arrive : R_TRIG;   (* a new box reached the sensor *)
  Total  : CTU;      (* every box *)
  Left   : CTD;      (* what is left of an order of 8 short boxes *)
  Push   : TP;
END_VAR

(* 1. START loads the order into CTD and runs the belt *)
Belt := (Start OR Belt) AND NOT Stop AND NOT Left.Q;

(* 2. One pulse per box *)
Arrive(CLK := PE);

(* 3. CTU counts up with no limit *)
Total(CU := Arrive.Q, R := FALSE, PV := 1000);

(* 4. A tall box is rejected; a short one counts down the order *)
Push(IN := Arrive.Q AND Tall, PT := T#600ms);
Pusher := Push.Q;
Left(CD := Arrive.Q AND NOT Tall, LD := Start, PV := 8);

(* 5. The order is complete *)
Lamp := Left.Q;

END_PROGRAM
