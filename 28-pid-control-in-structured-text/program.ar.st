(* ==============================================================
   الدرس 28 · التحكم المغلق
   الفكرة: متحكم PI يحسب نسبة تشغيل، والمضخة تنبض بنسبة زمنية لتبقي المستوى عند الهدف
   ============================================================== *)
PROGRAM LevelPI
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump, Valve, Lamp : BOOL;
END_VAR
VAR
  Run   : BOOL;
  SP    : REAL := 60.0;   (* الهدف % *)
  Kp    : REAL := 8.0;
  Ki    : REAL := 0.4;    (* لكل ثانية *)
  Err   : REAL;
  Integ : REAL;
  CV    : REAL;           (* الأمر 0 إلى 100% *)
  Ramp  : REAL;           (* سن منشار 0 إلى 100 كل ثانيتين *)
END_VAR

Run := (Start OR Run) AND NOT Stop;

(* 1. الخطأ والتكامل مع حماية من التشبع *)
Err := SP - Level;
IF Run AND CV > 0.0 AND CV < 100.0 THEN Integ := Integ + Ki * Err * 0.05; END_IF;
Integ := LIMIT(0.0, Integ, 100.0);

(* 2. خرج PI محصور *)
CV := LIMIT(0.0, Kp * Err + Integ, 100.0);

(* 3. تحويل النسبة إلى نبضات: تشغيل عندما CV أكبر من سن المنشار *)
Ramp := Ramp + 2.5;
IF Ramp >= 100.0 THEN Ramp := 0.0; END_IF;
Pump := Run AND CV > Ramp;

(* 4. حمل ثابت: الصمام مفتوح دائماً أثناء التشغيل *)
Valve := Run;
Lamp := Run AND ABS(Err) < 2.0;

END_PROGRAM
