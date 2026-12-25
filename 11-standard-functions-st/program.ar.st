(* ==============================================================
   الدرس 11 · الدوال القياسية
   الفكرة: ABS للانحراف، SQRT للتدفق، MIN و MAX لتتبع القمة، LIMIT لحصر الأمر
   ============================================================== *)
PROGRAM StdFunctions
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  Valve : BOOL;
  Lamp  : BOOL;
END_VAR
VAR
  SetPoint : REAL := 50.0;
  Error    : REAL;
  AbsError : REAL;
  Flow     : REAL;
  Peak     : REAL;
  Lowest   : REAL := 100.0;
  Command  : REAL;
END_VAR

(* 1. ABS: كم نحن بعيدون عن الهدف بغض النظر عن الاتجاه *)
Error := SetPoint - Level;
AbsError := ABS(Error);

(* 2. SQRT: التدفق عبر فتحة يتبع الجذر التربيعي للارتفاع *)
Flow := 12.0 * SQRT(Level);

(* 3. MAX و MIN: أعلى وأدنى مستوى منذ التشغيل *)
Peak := MAX(Peak, Level);
Lowest := MIN(Lowest, Level);

(* 4. LIMIT: أمر محصور بين 0 و 100 *)
Command := LIMIT(0.0, Error * 4.0, 100.0);

Pump := (Start OR Pump) AND NOT Stop AND Command > 0.0;
Valve := Level > SetPoint + 15.0;
Lamp := AbsError < 5.0;

END_PROGRAM
