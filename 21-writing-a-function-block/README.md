# 21. Writing a function block

A motor block with memory: a command, run feedback, and a fault timer if the feedback never arrives.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2021%20%C2%B7%20Writing%20a%20function%20block%0A%20%20%20Idea%3A%20a%20motor%20block%20with%20memory%3A%20a%20command%2C%20run%20feedback%2C%20and%20a%20fault%20timer%20if%20the%20feedback%20never%20arrives%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20MotorInline%0AVAR_INPUT%0A%20%20Start%2C%20Stop%2C%20Trip%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20KMain%2C%20KStar%2C%20KDelta%2C%20Fault%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20%28%2A%20these%20variables%20are%20FB_Motor%27s%20memory%20if%20it%20were%20a%20block%20%2A%29%0A%20%20Cmd%20%20%20%20%20%20%3A%20BOOL%3B%0A%20%20Feedback%20%3A%20BOOL%3B%0A%20%20FbTimer%20%20%3A%20TON%3B%0A%20%20StarTmr%20%20%20%20%3A%20TON%3B%0A%20%20Latched%20%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%201.%20Command%3A%20seals%20in%2C%20drops%20on%20STOP%20or%20a%20fault%20%2A%29%0ACmd%20%3A%3D%20%28Start%20OR%20Cmd%29%20AND%20NOT%20Stop%20AND%20NOT%20Latched%3B%0A%0A%28%2A%202.%20Feedback%3A%20the%20main%20contactor%20pulled%20in%20%2A%29%0AFeedback%20%3A%3D%20KMain%3B%0A%0A%28%2A%203.%20Fault%20if%20the%20command%20has%20no%20feedback%20for%201%20s%2C%20or%20the%20overload%20trips%20%2A%29%0AFbTimer%28IN%20%3A%3D%20Cmd%20AND%20NOT%20Feedback%2C%20PT%20%3A%3D%20T%231s%29%3B%0AIF%20FbTimer.Q%20OR%20Trip%20THEN%20Latched%20%3A%3D%20TRUE%3B%20END_IF%3B%0AIF%20Start%20AND%20NOT%20Trip%20THEN%20Latched%20%3A%3D%20FALSE%3B%20END_IF%3B%0A%0A%28%2A%204.%20Star%20for%204%20s%2C%20then%20delta%20%2A%29%0AStarTmr%28IN%20%3A%3D%20Cmd%2C%20PT%20%3A%3D%20T%234s%29%3B%0AKMain%20%3A%3D%20Cmd%3B%0AKStar%20%3A%3D%20Cmd%20AND%20NOT%20StarTmr.Q%20AND%20NOT%20KDelta%3B%0AKDelta%20%3A%3D%20Cmd%20AND%20StarTmr.Q%20AND%20NOT%20KStar%3B%0AFault%20%3A%3D%20Latched%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2021%20%C2%B7%20%D9%83%D8%AA%D8%A7%D8%A8%D8%A9%20%D9%83%D8%AA%D9%84%D8%A9%20%D9%88%D8%B8%D9%8A%D9%81%D9%8A%D8%A9%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D9%83%D8%AA%D9%84%D8%A9%20%D9%85%D8%AD%D8%B1%D9%83%20%D9%84%D9%87%D8%A7%20%D8%B0%D8%A7%D9%83%D8%B1%D8%A9%3A%20%D8%A3%D9%85%D8%B1%D8%8C%20%D8%AA%D8%A3%D9%83%D9%8A%D8%AF%20%D8%AA%D8%B4%D8%BA%D9%8A%D9%84%D8%8C%20%D9%88%D9%85%D8%A4%D9%82%D8%AA%20%D8%B9%D8%B7%D9%84%20%D8%A5%D8%B0%D8%A7%20%D9%84%D9%85%20%D9%8A%D8%B5%D9%84%20%D8%A7%D9%84%D8%AA%D8%A3%D9%83%D9%8A%D8%AF%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20MotorInline%0AVAR_INPUT%0A%20%20Start%2C%20Stop%2C%20Trip%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20KMain%2C%20KStar%2C%20KDelta%2C%20Fault%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20%28%2A%20%D9%87%D8%B0%D9%87%20%D8%A7%D9%84%D9%85%D8%AA%D8%BA%D9%8A%D8%B1%D8%A7%D8%AA%20%D9%87%D9%8A%20%D8%B0%D8%A7%D9%83%D8%B1%D8%A9%20FB_Motor%20%D9%84%D9%88%20%D9%83%D8%A7%D9%86%D8%AA%20%D9%83%D8%AA%D9%84%D8%A9%20%2A%29%0A%20%20Cmd%20%20%20%20%20%20%3A%20BOOL%3B%0A%20%20Feedback%20%3A%20BOOL%3B%0A%20%20FbTimer%20%20%3A%20TON%3B%0A%20%20StarTmr%20%20%20%20%3A%20TON%3B%0A%20%20Latched%20%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%A7%D9%84%D8%A3%D9%85%D8%B1%3A%20%D9%8A%D9%85%D8%B3%D9%83%20%D9%86%D9%81%D8%B3%D9%87%20%D9%88%D9%8A%D8%B3%D9%82%D8%B7%20%D8%B9%D9%86%D8%AF%20STOP%20%D8%A3%D9%88%20%D8%A7%D9%84%D8%B9%D8%B7%D9%84%20%2A%29%0ACmd%20%3A%3D%20%28Start%20OR%20Cmd%29%20AND%20NOT%20Stop%20AND%20NOT%20Latched%3B%0A%0A%28%2A%202.%20%D8%A7%D9%84%D8%AA%D8%A3%D9%83%D9%8A%D8%AF%3A%20%D8%A7%D9%84%D9%83%D9%88%D9%86%D8%AA%D8%A7%D9%83%D8%AA%D9%88%D8%B1%20%D8%A7%D9%84%D8%B1%D8%A6%D9%8A%D8%B3%D9%8A%20%D8%B3%D8%AD%D8%A8%20%2A%29%0AFeedback%20%3A%3D%20KMain%3B%0A%0A%28%2A%203.%20%D8%B9%D8%B7%D9%84%20%D8%A5%D8%B0%D8%A7%20%D8%A8%D9%82%D9%8A%20%D8%A7%D9%84%D8%A3%D9%85%D8%B1%20%D8%AF%D9%88%D9%86%20%D8%AA%D8%A3%D9%83%D9%8A%D8%AF%20%D8%AB%D8%A7%D9%86%D9%8A%D8%A9%20%D9%88%D8%A7%D8%AD%D8%AF%D8%A9%D8%8C%20%D8%A3%D9%88%20%D9%81%D8%B5%D9%84%20%D8%A7%D9%84%D8%AD%D9%85%D9%84%20%D8%A7%D9%84%D8%B2%D8%A7%D8%A6%D8%AF%20%2A%29%0AFbTimer%28IN%20%3A%3D%20Cmd%20AND%20NOT%20Feedback%2C%20PT%20%3A%3D%20T%231s%29%3B%0AIF%20FbTimer.Q%20OR%20Trip%20THEN%20Latched%20%3A%3D%20TRUE%3B%20END_IF%3B%0AIF%20Start%20AND%20NOT%20Trip%20THEN%20Latched%20%3A%3D%20FALSE%3B%20END_IF%3B%0A%0A%28%2A%204.%20%D9%86%D8%AC%D9%85%D8%A9%204%20%D8%AB%D9%88%D8%A7%D9%86%D9%8D%20%D8%AB%D9%85%20%D8%AF%D9%84%D8%AA%D8%A7%20%2A%29%0AStarTmr%28IN%20%3A%3D%20Cmd%2C%20PT%20%3A%3D%20T%234s%29%3B%0AKMain%20%3A%3D%20Cmd%3B%0AKStar%20%3A%3D%20Cmd%20AND%20NOT%20StarTmr.Q%20AND%20NOT%20KDelta%3B%0AKDelta%20%3A%3D%20Cmd%20AND%20StarTmr.Q%20AND%20NOT%20KStar%3B%0AFault%20%3A%3D%20Latched%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/writing-a-function-block)

Process: Star-delta motor

## Try this

1. Run the program and press START: the motor starts in star and moves to delta after 4 s.
2. Turn on OVERLOAD TRIP: Fault latches and the motor stops. Turn it off and press START to reset.
3. Change Feedback := KMain; to Feedback := FALSE; and download again: after one second the fault appears, because the feedback never came.

## Code

```iecst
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
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
