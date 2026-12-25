(* ==============================================================
   الدرس 8 · تحويل الأنواع والتدريج
   الفكرة: من مستوى % إلى إشارة 4-20 mA ثم إلى أمتار، مع LIMIT لحماية الحدود
   ============================================================== *)
PROGRAM Scaling
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  HiAlm : BOOL;
END_VAR
VAR
  mA      : REAL;          (* الإشارة كما يرسلها المرسل *)
  Meters  : REAL;          (* بالوحدات الهندسية *)
  Raw     : INT;           (* عدّ رقمي كما في بطاقة الإدخال *)
  EngLo   : REAL := 0.0;
  EngHi   : REAL := 5.0;   (* ارتفاع الخزان بالمتر *)
END_VAR

(* 1. المستوى % إلى تيار 4-20 mA *)
mA := 4.0 + Level * 0.16;

(* 2. التيار إلى عدّ رقمي 0-27648 (Siemens) *)
Raw := (mA - 4.0) / 16.0 * 27648.0;

(* 3. العدّ إلى أمتار، ثم LIMIT يمنع ما خارج المدى *)
Meters := EngLo + Raw / 27648.0 * (EngHi - EngLo);
Meters := LIMIT(EngLo, Meters, EngHi);

Pump := (Start OR Pump) AND NOT Stop AND Meters < 4.5;
HiAlm := Meters > 4.2;

END_PROGRAM
