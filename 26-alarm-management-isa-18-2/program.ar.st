(* ==============================================================
   الدرس 26 · إدارة الإنذارات
   الفكرة: إنذار بتأخير وحزمة ميتة، يُمسك حتى الإقرار، ويومض حتى يُقرّ ثم يثبت
   ============================================================== *)
PROGRAM AlarmHiLo
VAR_INPUT
  Start : BOOL;    (* يعمل هنا كزر إقرار ACK *)
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump, Valve, Lamp, HiAlm : BOOL;
END_VAR
VAR
  HiOn    : BOOL;          (* الحالة بعد الحزمة الميتة *)
  HiDly   : TON;           (* تأخير التفعيل *)
  HiLat   : BOOL;          (* ممسوك *)
  HiUnack : BOOL;          (* لم يُقرّ بعد *)
  Blink   : TON;
  Flash   : BOOL;
  AckEdge : R_TRIG;
END_VAR

(* 1. حزمة ميتة: يتفعّل فوق 80 ولا يزول إلا تحت 75 *)
IF Level > 80.0 THEN HiOn := TRUE; ELSIF Level < 75.0 THEN HiOn := FALSE; END_IF;

(* 2. تأخير ثانيتين ضد الاهتزاز *)
HiDly(IN := HiOn, PT := T#2s);

(* 3. الإمساك وعدم الإقرار *)
AckEdge(CLK := Start);
IF HiDly.Q AND NOT HiLat THEN HiLat := TRUE; HiUnack := TRUE; END_IF;
IF AckEdge.Q THEN HiUnack := FALSE; END_IF;
IF NOT HiOn AND NOT HiUnack THEN HiLat := FALSE; END_IF;

(* 4. وميض قبل الإقرار وثبات بعده *)
Blink(IN := NOT Blink.Q, PT := T#400ms);
IF Blink.Q THEN Flash := NOT Flash; END_IF;
Lamp := HiLat AND (Flash OR NOT HiUnack);
HiAlm := HiLat;

(* 5. العملية: تعبئة إلى 85 ثم تفريغ إلى 60 *)
IF Level < 60.0 THEN Pump := TRUE; ELSIF Level > 85.0 THEN Pump := FALSE; END_IF;
Valve := NOT Pump AND NOT Stop;

END_PROGRAM
