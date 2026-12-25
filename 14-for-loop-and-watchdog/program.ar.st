(* ==============================================================
   الدرس 14 · حلقة FOR
   الفكرة: الحلقة كلها تُنفَّذ داخل مسح واحد، فحجمها يدخل في زمن المسح والـ Watchdog
   ============================================================== *)
PROGRAM ForLoop
VAR_INPUT
  S1, S2 : BOOL;   (* تكبير عدد الدورات *)
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Steps : INT;
  i     : INT;
  Sum   : DINT;
  Evens : INT;
END_VAR

(* 1. عدد الدورات من المفاتيح: 10 أو 100 أو 1000 *)
Steps := 10;
IF S1 THEN Steps := 100; END_IF;
IF S2 THEN Steps := 1000; END_IF;

(* 2. الحلقة تبدأ من الصفر في كل مسح *)
Sum := 0;
Evens := 0;
FOR i := 1 TO Steps DO
  Sum := Sum + i;
  IF i MOD 2 = 0 THEN Evens := Evens + 1; END_IF;
END_FOR;

(* 3. النتيجة جاهزة في نفس المسح *)
L1 := Sum = 55;
L2 := Sum = 5050;
L3 := Sum = 500500;

END_PROGRAM
