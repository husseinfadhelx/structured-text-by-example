(* ==============================================================
   الدرس 15 · حلقة WHILE
   الفكرة: WHILE تكرر حتى يتحقق الشرط، ولذلك تحتاج حارساً يضمن أنها تنتهي
   ============================================================== *)
PROGRAM WhileBounded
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
  Room  : REAL;
  Shots : INT;    (* كم جرعة 7.5% تتسع قبل الامتلاء *)
  Guard : INT;    (* الحارس: حد أقصى للدورات *)
END_VAR

(* 1. نبدأ من المستوى الحالي في كل مسح *)
Room := Level;
Shots := 0;
Guard := 0;

(* 2. أضف جرعات حتى 95%، والحارس يمنع الحلقة اللانهائية *)
WHILE Room + 7.5 <= 95.0 AND Guard < 50 DO
  Room := Room + 7.5;
  Shots := Shots + 1;
  Guard := Guard + 1;
END_WHILE;

Pump := (Start OR Pump) AND NOT Stop AND Shots > 0;
Lamp := Shots <= 2;

END_PROGRAM
