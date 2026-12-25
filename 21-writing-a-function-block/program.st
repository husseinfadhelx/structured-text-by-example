(* ==============================================================
   Lesson 21 · Writing a function block
   Idea: a motor block with memory: a command, run feedback, and a fault timer if the feedback never arrives
   ============================================================== *)
PROGRAM MotorInline
VAR_INPUT
  Start, Stop, Trip : BOOL;
END_VAR
VAR_OUTPUT
  KMain, KStar, KDelta, Fault : BOOL;
END_VAR
VAR
  (* these variables are FB_Motor's memory if it were a block *)
  Cmd      : BOOL;
  Feedback : BOOL;
  FbTimer  : TON;
  StarTmr    : TON;
  Latched  : BOOL;
END_VAR

(* 1. Command: seals in, drops on STOP or a fault *)
Cmd := (Start OR Cmd) AND NOT Stop AND NOT Latched;

(* 2. Feedback: the main contactor pulled in *)
Feedback := KMain;

(* 3. Fault if the command has no feedback for 1 s, or the overload trips *)
FbTimer(IN := Cmd AND NOT Feedback, PT := T#1s);
IF FbTimer.Q OR Trip THEN Latched := TRUE; END_IF;
IF Start AND NOT Trip THEN Latched := FALSE; END_IF;

(* 4. Star for 4 s, then delta *)
StarTmr(IN := Cmd, PT := T#4s);
KMain := Cmd;
KStar := Cmd AND NOT StarTmr.Q AND NOT KDelta;
KDelta := Cmd AND StarTmr.Q AND NOT KStar;
Fault := Latched;

END_PROGRAM
