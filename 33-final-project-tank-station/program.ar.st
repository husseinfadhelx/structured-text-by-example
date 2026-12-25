(* ==============================================================
   الدرس 33 · المشروع النهائي
   الفكرة: محطة كاملة: آلة حالات، عدّاد دفعات، إنذار ممسوك، وإيقاف آمن من أي خطوة
   ============================================================== *)
PROGRAM TankStation
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
  LSH   : BOOL;     (* مفتاح مستوى عالٍ مستقل للسلامة *)
  LSL   : BOOL;
END_VAR
VAR_OUTPUT
  Pump, Valve, Lamp, HiAlm : BOOL;
END_VAR
VAR
  Step     : INT := 0;    (* 0 جاهز، 1 تعبئة، 2 تهدئة، 3 تفريغ، 4 اكتمال *)
  SettleT  : TON;
  StepT    : TON;
  Last     : INT;
  Batches  : CTU;
  Next     : R_TRIG;
  Trip     : BOOL;
  Target   : INT := 3;    (* عدد الدفعات في الوردية *)
END_VAR

(* 1. السلامة أولاً: مفتاح LSH أو خطوة عالقة توقف كل شيء *)
StepT(IN := Step = Last AND Step <> 0, PT := T#25s);
Last := Step;
IF LSH OR StepT.Q THEN Trip := TRUE; END_IF;
IF Stop THEN Trip := FALSE; Step := 0; END_IF;

(* 2. التسلسل *)
SettleT(IN := Step = 2, PT := T#3s);
CASE Step OF
  0: IF Start AND NOT Trip AND NOT Batches.Q THEN Step := 1; END_IF;
  1: IF Level >= 80.0 THEN Step := 2; END_IF;
  2: IF SettleT.Q THEN Step := 3; END_IF;
  3: IF LSL OR Level <= 12.0 THEN Step := 4; END_IF;
  4: IF Batches.Q THEN Step := 0; ELSE Step := 1; END_IF;
END_CASE;
IF Trip THEN Step := 0; END_IF;

(* 3. عدّ الدفعات المكتملة، و START جديد يبدأ وردية جديدة *)
Next(CLK := Step = 4);
Batches(CU := Next.Q, R := Start AND Step = 0 AND Batches.Q, PV := Target);

(* 4. المخارج *)
Pump := Step = 1;
Valve := Step = 3;
Lamp := Batches.Q;
HiAlm := Trip;

END_PROGRAM
