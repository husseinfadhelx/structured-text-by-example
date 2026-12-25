(* ==============================================================
   الدرس 17 · المؤقتات
   الفكرة: ثلاثة مؤقتات جنباً إلى جنب: TON يؤخر التشغيل، TOF يؤخر الإطفاء، TP نبضة ثابتة
   ============================================================== *)
PROGRAM ThreeTimers
VAR_INPUT
  S1, S2 : BOOL;
  PB1    : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  OnDelay  : TON;
  OffDelay : TOF;
  Pulse    : TP;
END_VAR

(* 1. TON: L1 يضيء بعد ثانيتين من رفع S1 *)
OnDelay(IN := S1, PT := T#2s);
L1 := OnDelay.Q;

(* 2. TOF: L2 يبقى 3 ثوانٍ بعد إطفاء S2 *)
OffDelay(IN := S2, PT := T#3s);
L2 := OffDelay.Q;

(* 3. TP: ضغطة على PB1 تعطي نبضة 1.5 ثانية مهما طالت *)
Pulse(IN := PB1, PT := T#1500ms);
L3 := Pulse.Q;

END_PROGRAM
