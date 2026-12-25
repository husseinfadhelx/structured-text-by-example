(* ==============================================================
   الدرس 6 · تعريف المتغيرات
   الفكرة: VAR_INPUT تُقرأ فقط، VAR_OUTPUT تذهب للعملية، و VAR ذاكرة داخلية بقيمة ابتدائية
   ============================================================== *)
PROGRAM Declarations
(* 1. المداخل: تأتي من الحساسات والأزرار *)
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  PE    : BOOL;   (* حساس ضوئي عند المكبس *)
  Tall  : BOOL;   (* حساس الارتفاع *)
END_VAR
(* 2. المخارج: تذهب إلى المحرك والمكبس والمصباح *)
VAR_OUTPUT
  Belt   : BOOL;
  Pusher : BOOL;
  Lamp   : BOOL;
END_VAR
(* 3. ذاكرة داخلية لها قيمة ابتدائية *)
VAR
  Target : INT := 3;     (* كم صندوقاً طويلاً نرفض ثم نتوقف *)
  Push   : TP;
  Edge   : R_TRIG;
  Done   : CTU;
END_VAR

Belt := (Start OR Belt) AND NOT Stop AND NOT Done.Q;

Edge(CLK := PE AND Tall);
Push(IN := Edge.Q, PT := T#600ms);
Pusher := Push.Q;

Done(CU := Edge.Q, R := Start, PV := Target);
Lamp := Done.Q;

END_PROGRAM
