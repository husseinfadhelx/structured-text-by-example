(* ==============================================================
   الدرس 18 · العدّادات
   الفكرة: CTU يعدّ الصناديق المارّة، و CTD يعدّ تنازلياً ما تبقى من الطلبية ثم يوقف السير
   ============================================================== *)
PROGRAM BoxCount
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  PE    : BOOL;
  Tall  : BOOL;
END_VAR
VAR_OUTPUT
  Belt   : BOOL;
  Pusher : BOOL;
  Lamp   : BOOL;
END_VAR
VAR
  Arrive : R_TRIG;   (* صندوق جديد وصل إلى الحساس *)
  Total  : CTU;      (* كل الصناديق *)
  Left   : CTD;      (* ما تبقى من طلبية 8 صناديق قصيرة *)
  Push   : TP;
END_VAR

(* 1. START يحمّل الطلبية في CTD ويشغّل السير *)
Belt := (Start OR Belt) AND NOT Stop AND NOT Left.Q;

(* 2. نبضة واحدة لكل صندوق *)
Arrive(CLK := PE);

(* 3. CTU يعدّ للأعلى بلا حد *)
Total(CU := Arrive.Q, R := FALSE, PV := 1000);

(* 4. الطويل يُرفض، والقصير ينقص من الطلبية *)
Push(IN := Arrive.Q AND Tall, PT := T#600ms);
Pusher := Push.Q;
Left(CD := Arrive.Q AND NOT Tall, LD := Start, PV := 8);

(* 5. الطلبية اكتملت *)
Lamp := Left.Q;

END_PROGRAM
