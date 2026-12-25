(* ==============================================================
   الدرس 31 · الاختبار وإيجاد الأخطاء
   الفكرة: في هذا البرنامج خطأ مقصود: اعثر عليه بالمحاكاة وجدول المراقبة قبل أن يصل للموقع
   ============================================================== *)
PROGRAM FindTheBug
VAR_INPUT
  BtnOpen, BtnClose : BOOL;
  LsOpen, LsClosed  : BOOL;
  Beam : BOOL;
END_VAR
VAR_OUTPUT
  MotUp, MotDown, Beacon : BOOL;
END_VAR
VAR
  Warn : TON;
END_VAR

(* 1. تحذير ثانية واحدة قبل أي حركة *)
Warn(IN := BtnOpen OR BtnClose OR MotUp OR MotDown, PT := T#1s);
Beacon := BtnOpen OR BtnClose OR MotUp OR MotDown;

(* 2. الصعود *)
MotUp := ((BtnOpen AND Warn.Q) OR MotUp) AND NOT LsOpen AND NOT MotDown;

(* 3. النزول: هناك شرط أمان مفقود هنا *)
MotDown := ((BtnClose AND Warn.Q) OR MotDown) AND NOT LsClosed AND NOT MotUp;

END_PROGRAM
