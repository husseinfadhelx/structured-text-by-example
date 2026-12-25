(* ==============================================================
   الدرس 22 · المصفوفات
   الفكرة: متوسط متحرك لأربع قراءات: ما تفعله مصفوفة بحلقة، مكتوباً هنا بأربعة متغيرات
   ============================================================== *)
PROGRAM MovingAvg
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  Valve : BOOL;
END_VAR
VAR
  (* Smp1 إلى Smp4 تقوم مقام Samples : ARRAY[1..4] OF REAL *)
  Smp1, Smp2, Smp3, Smp4 : REAL;
  Avg   : REAL;
  Tick  : TON;
END_VAR

(* 1. عيّنة كل نصف ثانية *)
Tick(IN := NOT Tick.Q, PT := T#500ms);
IF Tick.Q THEN
  (* 2. إزاحة: الأقدم يخرج والأحدث يدخل *)
  Smp4 := Smp3;
  Smp3 := Smp2;
  Smp2 := Smp1;
  Smp1 := Level;
END_IF;

(* 3. المتوسط: في المصفوفة تكون حلقة FOR من 1 إلى 4 *)
Avg := (Smp1 + Smp2 + Smp3 + Smp4) / 4.0;

(* 4. القرار على المتوسط لا على القراءة الخام *)
Pump := (Start OR Pump) AND NOT Stop AND Avg < 70.0;
Valve := NOT Pump AND Avg > 40.0;

END_PROGRAM
