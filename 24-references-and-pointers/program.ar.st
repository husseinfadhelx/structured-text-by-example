(* ==============================================================
   الدرس 24 · المراجع والمؤشرات
   الفكرة: اختيار الهدف برقم بدل المؤشر: نفس الأمر يذهب إلى مصباح يحدده Index
   ============================================================== *)
PROGRAM SelectNotPoint
VAR_INPUT
  S1, S2 : BOOL;     (* رقم الهدف بالثنائي: 0 إلى 3 *)
  S4     : BOOL;     (* الأمر نفسه *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR
VAR
  Index : INT;
END_VAR

(* 1. Index من مفتاحين *)
Index := 0;
IF S1 THEN Index := Index + 1; END_IF;
IF S2 THEN Index := Index + 2; END_IF;

(* 2. بدل مؤشر إلى مصباح: CASE يوجّه الأمر للهدف الصحيح فقط *)
L1 := FALSE; L2 := FALSE; L3 := FALSE; L4 := FALSE;
CASE Index OF
  0: L1 := S4;
  1: L2 := S4;
  2: L3 := S4;
  3: L4 := S4;
END_CASE;

END_PROGRAM
