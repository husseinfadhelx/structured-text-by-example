# 06. Declaring variables

VAR_INPUT is read-only, VAR_OUTPUT goes to the process, VAR is internal memory with a starting value.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%206%20%C2%B7%20Declaring%20variables%0A%20%20%20Idea%3A%20VAR_INPUT%20is%20read-only%2C%20VAR_OUTPUT%20goes%20to%20the%20process%2C%20VAR%20is%20internal%20memory%20with%20a%20starting%20value%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Declarations%0A%28%2A%201.%20Inputs%3A%20they%20come%20from%20sensors%20and%20buttons%20%2A%29%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20PE%20%20%20%20%3A%20BOOL%3B%20%20%20%28%2A%20photo-eye%20at%20the%20pusher%20%2A%29%0A%20%20Tall%20%20%3A%20BOOL%3B%20%20%20%28%2A%20height%20sensor%20%2A%29%0AEND_VAR%0A%28%2A%202.%20Outputs%3A%20they%20drive%20the%20motor%2C%20the%20pusher%20and%20the%20lamp%20%2A%29%0AVAR_OUTPUT%0A%20%20Belt%20%20%20%3A%20BOOL%3B%0A%20%20Pusher%20%3A%20BOOL%3B%0A%20%20Lamp%20%20%20%3A%20BOOL%3B%0AEND_VAR%0A%28%2A%203.%20Internal%20memory%20with%20a%20starting%20value%20%2A%29%0AVAR%0A%20%20Target%20%3A%20INT%20%3A%3D%203%3B%20%20%20%20%20%28%2A%20how%20many%20tall%20boxes%20to%20reject%2C%20then%20stop%20%2A%29%0A%20%20Push%20%20%20%3A%20TP%3B%0A%20%20Edge%20%20%20%3A%20R_TRIG%3B%0A%20%20Done%20%20%20%3A%20CTU%3B%0AEND_VAR%0A%0ABelt%20%3A%3D%20%28Start%20OR%20Belt%29%20AND%20NOT%20Stop%20AND%20NOT%20Done.Q%3B%0A%0AEdge%28CLK%20%3A%3D%20PE%20AND%20Tall%29%3B%0APush%28IN%20%3A%3D%20Edge.Q%2C%20PT%20%3A%3D%20T%23600ms%29%3B%0APusher%20%3A%3D%20Push.Q%3B%0A%0ADone%28CU%20%3A%3D%20Edge.Q%2C%20R%20%3A%3D%20Start%2C%20PV%20%3A%3D%20Target%29%3B%0ALamp%20%3A%3D%20Done.Q%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%206%20%C2%B7%20%D8%AA%D8%B9%D8%B1%D9%8A%D9%81%20%D8%A7%D9%84%D9%85%D8%AA%D8%BA%D9%8A%D8%B1%D8%A7%D8%AA%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20VAR_INPUT%20%D8%AA%D9%8F%D9%82%D8%B1%D8%A3%20%D9%81%D9%82%D8%B7%D8%8C%20VAR_OUTPUT%20%D8%AA%D8%B0%D9%87%D8%A8%20%D9%84%D9%84%D8%B9%D9%85%D9%84%D9%8A%D8%A9%D8%8C%20%D9%88%20VAR%20%D8%B0%D8%A7%D9%83%D8%B1%D8%A9%20%D8%AF%D8%A7%D8%AE%D9%84%D9%8A%D8%A9%20%D8%A8%D9%82%D9%8A%D9%85%D8%A9%20%D8%A7%D8%A8%D8%AA%D8%AF%D8%A7%D8%A6%D9%8A%D8%A9%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Declarations%0A%28%2A%201.%20%D8%A7%D9%84%D9%85%D8%AF%D8%A7%D8%AE%D9%84%3A%20%D8%AA%D8%A3%D8%AA%D9%8A%20%D9%85%D9%86%20%D8%A7%D9%84%D8%AD%D8%B3%D8%A7%D8%B3%D8%A7%D8%AA%20%D9%88%D8%A7%D9%84%D8%A3%D8%B2%D8%B1%D8%A7%D8%B1%20%2A%29%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20PE%20%20%20%20%3A%20BOOL%3B%20%20%20%28%2A%20%D8%AD%D8%B3%D8%A7%D8%B3%20%D8%B6%D9%88%D8%A6%D9%8A%20%D8%B9%D9%86%D8%AF%20%D8%A7%D9%84%D9%85%D9%83%D8%A8%D8%B3%20%2A%29%0A%20%20Tall%20%20%3A%20BOOL%3B%20%20%20%28%2A%20%D8%AD%D8%B3%D8%A7%D8%B3%20%D8%A7%D9%84%D8%A7%D8%B1%D8%AA%D9%81%D8%A7%D8%B9%20%2A%29%0AEND_VAR%0A%28%2A%202.%20%D8%A7%D9%84%D9%85%D8%AE%D8%A7%D8%B1%D8%AC%3A%20%D8%AA%D8%B0%D9%87%D8%A8%20%D8%A5%D9%84%D9%89%20%D8%A7%D9%84%D9%85%D8%AD%D8%B1%D9%83%20%D9%88%D8%A7%D9%84%D9%85%D9%83%D8%A8%D8%B3%20%D9%88%D8%A7%D9%84%D9%85%D8%B5%D8%A8%D8%A7%D8%AD%20%2A%29%0AVAR_OUTPUT%0A%20%20Belt%20%20%20%3A%20BOOL%3B%0A%20%20Pusher%20%3A%20BOOL%3B%0A%20%20Lamp%20%20%20%3A%20BOOL%3B%0AEND_VAR%0A%28%2A%203.%20%D8%B0%D8%A7%D9%83%D8%B1%D8%A9%20%D8%AF%D8%A7%D8%AE%D9%84%D9%8A%D8%A9%20%D9%84%D9%87%D8%A7%20%D9%82%D9%8A%D9%85%D8%A9%20%D8%A7%D8%A8%D8%AA%D8%AF%D8%A7%D8%A6%D9%8A%D8%A9%20%2A%29%0AVAR%0A%20%20Target%20%3A%20INT%20%3A%3D%203%3B%20%20%20%20%20%28%2A%20%D9%83%D9%85%20%D8%B5%D9%86%D8%AF%D9%88%D9%82%D8%A7%D9%8B%20%D8%B7%D9%88%D9%8A%D9%84%D8%A7%D9%8B%20%D9%86%D8%B1%D9%81%D8%B6%20%D8%AB%D9%85%20%D9%86%D8%AA%D9%88%D9%82%D9%81%20%2A%29%0A%20%20Push%20%20%20%3A%20TP%3B%0A%20%20Edge%20%20%20%3A%20R_TRIG%3B%0A%20%20Done%20%20%20%3A%20CTU%3B%0AEND_VAR%0A%0ABelt%20%3A%3D%20%28Start%20OR%20Belt%29%20AND%20NOT%20Stop%20AND%20NOT%20Done.Q%3B%0A%0AEdge%28CLK%20%3A%3D%20PE%20AND%20Tall%29%3B%0APush%28IN%20%3A%3D%20Edge.Q%2C%20PT%20%3A%3D%20T%23600ms%29%3B%0APusher%20%3A%3D%20Push.Q%3B%0A%0ADone%28CU%20%3A%3D%20Edge.Q%2C%20R%20%3A%3D%20Start%2C%20PV%20%3A%3D%20Target%29%3B%0ALamp%20%3A%3D%20Done.Q%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/declaring-variables-var-sections)

Process: Conveyor

## Try this

1. Run the program and press START: the belt runs and the pusher rejects the tall boxes.
2. After 3 rejects the belt stops and the lamp lights, because Target starts at 3.
3. Change Target to 5 in its declaration line only and download again.
4. Try adding Start := TRUE; at the end: the compiler refuses it because Start is a VAR_INPUT.

## Code

```iecst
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
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
