(* ==============================================================
   الدرس 21 · كتابة كتلة وظيفية
   الفكرة: كتلة محرك لها ذاكرة: أمر، تأكيد تشغيل، ومؤقت عطل إذا لم يصل التأكيد
   ============================================================== *)
PROGRAM MotorInline
VAR_INPUT
  Start, Stop, Trip : BOOL;
END_VAR
VAR_OUTPUT
  KMain, KStar, KDelta, Fault : BOOL;
END_VAR
VAR
  (* هذه المتغيرات هي ذاكرة FB_Motor لو كانت كتلة *)
  Cmd      : BOOL;
  Feedback : BOOL;
  FbTimer  : TON;
  StarTmr    : TON;
  Latched  : BOOL;
END_VAR

(* 1. الأمر: يمسك نفسه ويسقط عند STOP أو العطل *)
Cmd := (Start OR Cmd) AND NOT Stop AND NOT Latched;

(* 2. التأكيد: الكونتاكتور الرئيسي سحب *)
Feedback := KMain;

(* 3. عطل إذا بقي الأمر دون تأكيد ثانية واحدة، أو فصل الحمل الزائد *)
FbTimer(IN := Cmd AND NOT Feedback, PT := T#1s);
IF FbTimer.Q OR Trip THEN Latched := TRUE; END_IF;
IF Start AND NOT Trip THEN Latched := FALSE; END_IF;

(* 4. نجمة 4 ثوانٍ ثم دلتا *)
StarTmr(IN := Cmd, PT := T#4s);
KMain := Cmd;
KStar := Cmd AND NOT StarTmr.Q AND NOT KDelta;
KDelta := Cmd AND StarTmr.Q AND NOT KStar;
Fault := Latched;

END_PROGRAM
