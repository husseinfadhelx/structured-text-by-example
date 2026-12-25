(* ==============================================================
   الدرس 7 · القيم الحرفية
   الفكرة: نفس الرقم يُكتب 10 أو 16#A أو 2#1010، وهنا عدّاد ثنائي يظهر على المصابيح
   ============================================================== *)
PROGRAM Literals
VAR_INPUT
  S1 : BOOL;     (* تشغيل العدّاد *)
  PB2 : BOOL;    (* تصفير *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR
VAR
  Count  : INT;
  Limit  : INT := 2#1111;   (* 15 بالثنائي *)
  Ten    : INT := 16#A;     (* 10 بالست عشري *)
  Bit1, Bit2, Bit3 : INT;
  Tick   : TON;
END_VAR

(* 1. نبضة كل نصف ثانية بقيمة زمنية T#500ms *)
Tick(IN := S1 AND NOT Tick.Q, PT := T#500ms);
IF Tick.Q THEN Count := Count + 1; END_IF;
IF Count > Limit OR PB2 THEN Count := 0; END_IF;

(* 2. فك العدد إلى بتات: القسمة الصحيحة ثم MOD *)
Bit1 := Count / 2;
Bit2 := Count / 4;
Bit3 := Count / 8;
L1 := Count MOD 2 = 1;
L2 := Bit1 MOD 2 = 1;
L3 := Bit2 MOD 2 = 1;
L4 := Bit3 MOD 2 = 1;

END_PROGRAM
