(* ==============================================================
   الدرس 5 · أنواع البيانات
   الفكرة: لكل قيمة نوعها: BOOL للتشغيل، REAL للقياس، DINT للعدّ، TIME للزمن
   ============================================================== *)
PROGRAM TypesTour
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;          (* REAL: قياس تناظري بكسور *)
END_VAR
VAR_OUTPUT
  Pump : BOOL;           (* BOOL: تشغيل أو إطفاء *)
  Lamp : BOOL;
END_VAR
VAR
  Counter : DINT;        (* DINT: يتراكم، فلا نستخدم INT *)
  Step    : INT;         (* INT: رقم خطوة صغير *)
  Bar     : REAL;
  Delay   : TIME := T#2s;   (* TIME: مدة تكتب بالصيغة T# *)
  OnTmr   : TON;
END_VAR

(* 1. عدّاد مسح من نوع DINT *)
Counter := Counter + 1;

(* 2. تحويل المستوى إلى ضغط 0 إلى 16 bar *)
Bar := Level * 0.16;

(* 3. INT يأخذ الجزء الصحيح فقط *)
Step := Bar;

Pump := (Start OR Pump) AND NOT Stop AND Level < 90.0;

(* 4. مؤقت يأخذ قيمة من نوع TIME *)
OnTmr(IN := Pump, PT := Delay);
Lamp := OnTmr.Q;

END_PROGRAM
