# 29. Motors and valves in practice

A complete star-delta starter: permissive, interlock, a changeover gap and a latched fault.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2029%20%C2%B7%20Motors%20and%20valves%20in%20practice%0A%20%20%20Idea%3A%20a%20complete%20star-delta%20starter%3A%20permissive%2C%20interlock%2C%20a%20changeover%20gap%20and%20a%20latched%20fault%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20StarDeltaPro%0AVAR_INPUT%0A%20%20Start%2C%20Stop%2C%20Trip%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20KMain%2C%20KStar%2C%20KDelta%2C%20Fault%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Permit%20%20%3A%20BOOL%3B%0A%20%20Run%20%20%20%20%20%3A%20BOOL%3B%0A%20%20StarTmr%20%20%20%3A%20TON%3B%20%20%20%20%20%28%2A%20time%20in%20star%20%2A%29%0A%20%20GapT%20%20%20%20%3A%20TON%3B%20%20%20%20%20%28%2A%20100%20ms%20gap%20between%20star%20and%20delta%20%2A%29%0A%20%20FaultL%20%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%201.%20Permissive%3A%20no%20fault%2C%20no%20overload%20%2A%29%0APermit%20%3A%3D%20NOT%20Trip%20AND%20NOT%20FaultL%3B%0A%0A%28%2A%202.%20The%20command%20%2A%29%0ARun%20%3A%3D%20%28Start%20OR%20Run%29%20AND%20NOT%20Stop%20AND%20Permit%3B%0A%0A%28%2A%203.%20Star%20for%205%20s%2C%20then%20a%20gap%2C%20then%20delta%20%2A%29%0AStarTmr%28IN%20%3A%3D%20Run%2C%20PT%20%3A%3D%20T%235s%29%3B%0AGapT%28IN%20%3A%3D%20StarTmr.Q%2C%20PT%20%3A%3D%20T%23100ms%29%3B%0A%0AKMain%20%3A%3D%20Run%3B%0AKStar%20%3A%3D%20Run%20AND%20NOT%20StarTmr.Q%20AND%20NOT%20KDelta%3B%0AKDelta%20%3A%3D%20Run%20AND%20GapT.Q%20AND%20NOT%20KStar%3B%0A%0A%28%2A%204.%20The%20fault%20latches%20until%20STOP%20with%20the%20cause%20gone%20%2A%29%0AIF%20Trip%20THEN%20FaultL%20%3A%3D%20TRUE%3B%20END_IF%3B%0AIF%20Stop%20AND%20NOT%20Trip%20THEN%20FaultL%20%3A%3D%20FALSE%3B%20END_IF%3B%0AFault%20%3A%3D%20FaultL%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2029%20%C2%B7%20%D8%A7%D9%84%D9%85%D8%AD%D8%B1%D9%83%D8%A7%D8%AA%20%D9%88%D8%A7%D9%84%D8%B5%D9%85%D8%A7%D9%85%D8%A7%D8%AA%20%D8%B9%D9%85%D9%84%D9%8A%D8%A7%D9%8B%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%A8%D8%A7%D8%AF%D8%A6%20%D9%86%D8%AC%D9%85%D8%A9%2F%D8%AF%D9%84%D8%AA%D8%A7%20%D9%83%D8%A7%D9%85%D9%84%3A%20%D8%B3%D9%85%D8%A7%D8%AD%D9%8A%D8%A9%D8%8C%20%D8%AD%D9%85%D8%A7%D9%8A%D8%A9%20%D9%85%D8%AA%D8%A8%D8%A7%D8%AF%D9%84%D8%A9%D8%8C%20%D9%81%D8%AA%D8%B1%D8%A9%20%D8%A7%D9%86%D8%AA%D9%82%D8%A7%D9%84%D8%8C%20%D9%88%D8%B9%D8%B7%D9%84%20%D9%85%D9%85%D8%B3%D9%88%D9%83%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20StarDeltaPro%0AVAR_INPUT%0A%20%20Start%2C%20Stop%2C%20Trip%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20KMain%2C%20KStar%2C%20KDelta%2C%20Fault%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Permit%20%20%3A%20BOOL%3B%0A%20%20Run%20%20%20%20%20%3A%20BOOL%3B%0A%20%20StarTmr%20%20%20%3A%20TON%3B%20%20%20%20%20%28%2A%20%D8%B2%D9%85%D9%86%20%D8%A7%D9%84%D9%86%D8%AC%D9%85%D8%A9%20%2A%29%0A%20%20GapT%20%20%20%20%3A%20TON%3B%20%20%20%20%20%28%2A%20%D9%81%D8%AC%D9%88%D8%A9%20100ms%20%D8%A8%D9%8A%D9%86%20%D8%A7%D9%84%D9%86%D8%AC%D9%85%D8%A9%20%D9%88%D8%A7%D9%84%D8%AF%D9%84%D8%AA%D8%A7%20%2A%29%0A%20%20FaultL%20%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%A7%D9%84%D8%B3%D9%85%D8%A7%D8%AD%D9%8A%D8%A9%3A%20%D9%84%D8%A7%20%D8%B9%D8%B7%D9%84%20%D9%88%D9%84%D8%A7%20%D8%AD%D9%85%D9%84%20%D8%B2%D8%A7%D8%A6%D8%AF%20%2A%29%0APermit%20%3A%3D%20NOT%20Trip%20AND%20NOT%20FaultL%3B%0A%0A%28%2A%202.%20%D8%A7%D9%84%D8%A3%D9%85%D8%B1%20%2A%29%0ARun%20%3A%3D%20%28Start%20OR%20Run%29%20AND%20NOT%20Stop%20AND%20Permit%3B%0A%0A%28%2A%203.%20%D8%A7%D9%84%D9%86%D8%AC%D9%85%D8%A9%205%20%D8%AB%D9%88%D8%A7%D9%86%D9%8D%D8%8C%20%D8%AB%D9%85%20%D9%81%D8%AC%D9%88%D8%A9%D8%8C%20%D8%AB%D9%85%20%D8%A7%D9%84%D8%AF%D9%84%D8%AA%D8%A7%20%2A%29%0AStarTmr%28IN%20%3A%3D%20Run%2C%20PT%20%3A%3D%20T%235s%29%3B%0AGapT%28IN%20%3A%3D%20StarTmr.Q%2C%20PT%20%3A%3D%20T%23100ms%29%3B%0A%0AKMain%20%3A%3D%20Run%3B%0AKStar%20%3A%3D%20Run%20AND%20NOT%20StarTmr.Q%20AND%20NOT%20KDelta%3B%0AKDelta%20%3A%3D%20Run%20AND%20GapT.Q%20AND%20NOT%20KStar%3B%0A%0A%28%2A%204.%20%D8%A7%D9%84%D8%B9%D8%B7%D9%84%20%D9%8A%D9%8F%D9%85%D8%B3%D9%83%20%D8%AD%D8%AA%D9%89%20STOP%20%D9%85%D8%B9%20%D8%B2%D9%88%D8%A7%D9%84%20%D8%A7%D9%84%D8%B3%D8%A8%D8%A8%20%2A%29%0AIF%20Trip%20THEN%20FaultL%20%3A%3D%20TRUE%3B%20END_IF%3B%0AIF%20Stop%20AND%20NOT%20Trip%20THEN%20FaultL%20%3A%3D%20FALSE%3B%20END_IF%3B%0AFault%20%3A%3D%20FaultL%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/motor-and-valve-control)

Process: Star-delta motor

## Try this

1. Run the program and press START: watch the current fall in star, then a small rise at the change to delta.
2. Turn on OVERLOAD TRIP: everything stops and Fault latches. Turn it off, then press STOP to reset.
3. Remove NOT KDelta from the KStar line and NOT KStar from the KDelta line, and use StarTmr.Q instead of GapT.Q: if the two overlap you get a SHORT Y+Δ.
4. Try PT := T#0s for star: a direct start with a high current trips the overload relay.

## Code

```iecst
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
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
