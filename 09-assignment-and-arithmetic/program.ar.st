(* ==============================================================
   الدرس 9 · الإسناد والحساب
   الفكرة: := يكتب القيمة، والضرب قبل الجمع، وقسمة INT تفقد الكسر
   ============================================================== *)
PROGRAM Arithmetic
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump : BOOL;
  Lamp : BOOL;
END_VAR
VAR
  Litres   : REAL;
  Last     : REAL;
  Rate     : REAL;        (* لتر في الدقيقة *)
  IntHalf  : INT;
  RealHalf : REAL;
  NoParens : REAL;
  Parens   : REAL;
END_VAR

(* 1. حجم الخزان 2500 لتر *)
Litres := Level / 100.0 * 2500.0;

(* 2. معدل التعبئة: الفرق بين مسحين ضرب 1200 مسح في الدقيقة *)
Rate := (Litres - Last) * 1200.0;
Last := Litres;

(* 3. القسمة: INT يقطع الكسر و REAL يحفظه *)
IntHalf := 7 / 2;
RealHalf := 7.0 / 2.0;

(* 4. الأولوية: الضرب أولاً إلا بالأقواس *)
NoParens := 2.0 + 3.0 * 4.0;
Parens := (2.0 + 3.0) * 4.0;

Pump := (Start OR Pump) AND NOT Stop AND Litres < 2200.0;
Lamp := Rate > 100.0;

END_PROGRAM
