(* ==============================================================
   الدرس 30 · ST عند كل الشركات
   الفكرة: برنامج بلا خصائص مصنّع يسهل نقله: انظر لوحة SCL لترى نسخة Siemens
   ============================================================== *)
PROGRAM Portable
VAR_INPUT
  Start, Stop, PE, Tall : BOOL;
END_VAR
VAR_OUTPUT
  Belt, Pusher, Lamp : BOOL;
END_VAR
VAR
  Arrive : R_TRIG;
  Push   : TP;
  Jam    : TON;
END_VAR

(* 1. فقط IEC 61131-3: بلا إضافات شركات، فلا يتغير إلا القليل بين البرامج *)
Belt := (Start OR Belt) AND NOT Stop AND NOT Jam.Q;

Arrive(CLK := PE);
Push(IN := Arrive.Q AND Tall, PT := T#600ms);
Pusher := Push.Q;

(* 2. انحشار: صندوق يبقى أمام الحساس 6 ثوانٍ *)
Jam(IN := PE AND Belt, PT := T#6s);
Lamp := Jam.Q;

END_PROGRAM
