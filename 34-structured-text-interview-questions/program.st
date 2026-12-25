(* ==============================================================
   Lesson 34 · Interview questions
   Idea: three classic interview questions as working programs: one-button toggle, two-hand control and a blinker
   ============================================================== *)
PROGRAM InterviewQuiz
VAR_INPUT
  PB1, PB2 : BOOL;
  S1       : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Edge  : R_TRIG;
  T1    : TON;
  T2    : TON;
  Gap1  : TOF;
  Gap2  : TOF;
END_VAR

(* Q1: one button for on and off. Answer: a rising edge, then a flip *)
Edge(CLK := PB1);
IF Edge.Q THEN L1 := NOT L1; END_IF;

(* Q2: two-hand control. Both buttons within half a second of each other, and both held *)
Gap1(IN := PB1, PT := T#500ms);
Gap2(IN := PB2, PT := T#500ms);
IF PB1 AND PB2 AND (L2 OR (Gap1.Q AND Gap2.Q)) THEN L2 := TRUE; ELSE L2 := FALSE; END_IF;

(* Q3: a blinker from two timers: 0.4 s on, 0.4 s off *)
T1(IN := S1 AND NOT T2.Q, PT := T#400ms);
T2(IN := T1.Q, PT := T#400ms);
L3 := S1 AND T1.Q;

END_PROGRAM
