(* ==============================================================
   الدرس 27 · معالجة الإشارة التناظرية
   الفكرة: سلسلة كاملة: تيار 4-20 mA، كشف السلك المقطوع حسب NE43، تحويل لوحدات، ثم ترشيح
   ============================================================== *)
PROGRAM AnalogChain
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;     (* يحاكي قطع السلك *)
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump, Valve, HiAlm : BOOL;
END_VAR
VAR
  mA     : REAL;
  Eng    : REAL;
  Filt   : REAL;
  Bad    : BOOL;
  Alpha  : REAL := 0.05;   (* قوة المرشح: أصغر يعني أنعم *)
END_VAR

(* 1. التيار من المرسل، و STOP يقطع السلك فيصبح 0 mA *)
mA := 4.0 + Level * 0.16;
IF Stop THEN mA := 0.0; END_IF;

(* 2. NE43: أقل من 3.6 أو أكثر من 21 يعني إشارة سيئة *)
Bad := mA < 3.6 OR mA > 21.0;

(* 3. إلى الوحدات الهندسية، ونحتفظ بآخر قيمة جيدة عند العطل *)
IF NOT Bad THEN Eng := (mA - 4.0) / 16.0 * 100.0; END_IF;

(* 4. مرشح من الدرجة الأولى *)
Filt := Filt + Alpha * (Eng - Filt);

(* 5. العملية تعمل على القيمة المرشحة، وتتوقف آمنة إذا ساءت الإشارة *)
IF Filt < 30.0 THEN Pump := TRUE; ELSIF Filt > 85.0 OR Bad THEN Pump := FALSE; END_IF;
Valve := NOT Pump AND Filt > 30.0 AND NOT Bad;
HiAlm := Bad;

END_PROGRAM
