(* ==============================================================
   الدرس 19 · SR و RS
   الفكرة: الصعود بكتلة SR والنزول بكتلة RS: عندما يأتي الأمران معاً تعرف أيهما يفوز
   ============================================================== *)
PROGRAM Latches
VAR_INPUT
  BtnOpen, BtnClose : BOOL;
  LsOpen, LsClosed  : BOOL;
  Beam : BOOL;
END_VAR
VAR_OUTPUT
  MotUp, MotDown, Beacon : BOOL;
END_VAR
VAR
  Up   : SR;   (* SET يفوز: يكفي أمر الفتح *)
  Down : RS;   (* RESET يفوز: الأمان أهم من الإغلاق *)
END_VAR

(* 1. الفتح ينجح حتى لو ضُغط CLOSE معه *)
Up(S1 := BtnOpen, R := LsOpen OR BtnClose);

(* 2. الإغلاق يتوقف دائماً عند الشعاع أو الوصول أو OPEN *)
Down(S := BtnClose, R1 := LsClosed OR Beam OR BtnOpen);

(* 3. حماية متبادلة على المخارج *)
MotUp := Up.Q1;
MotDown := Down.Q1 AND NOT Up.Q1;
Beacon := MotUp OR MotDown;

END_PROGRAM
