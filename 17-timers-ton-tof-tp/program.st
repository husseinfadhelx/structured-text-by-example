(* ==============================================================
   Lesson 17 · Timers
   Idea: three timers side by side: TON delays on, TOF delays off, TP gives a fixed pulse
   ============================================================== *)
PROGRAM ThreeTimers
VAR_INPUT
  S1, S2 : BOOL;
  PB1    : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  OnDelay  : TON;
  OffDelay : TOF;
  Pulse    : TP;
END_VAR

(* 1. TON: L1 lights 2 s after S1 goes on *)
OnDelay(IN := S1, PT := T#2s);
L1 := OnDelay.Q;

(* 2. TOF: L2 stays on 3 s after S2 goes off *)
OffDelay(IN := S2, PT := T#3s);
L2 := OffDelay.Q;

(* 3. TP: a press on PB1 gives a 1.5 s pulse, however long you hold *)
Pulse(IN := PB1, PT := T#1500ms);
L3 := Pulse.Q;

END_PROGRAM
