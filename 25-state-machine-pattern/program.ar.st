(* ==============================================================
   الدرس 25 · نمط آلة الحالات
   الفكرة: دفعة لا تعلق: كل خطوة لها شرط خروج ومؤقت حماية، و STOP يعيدها للبداية من أي مكان
   ============================================================== *)
PROGRAM BatchSeq
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump, Valve, Lamp, HiAlm : BOOL;
END_VAR
VAR
  Step    : INT := 0;    (* 0 جاهز، 1 تعبئة، 2 خلط، 3 تفريغ، 4 تمّ *)
  StepT   : TON;         (* زمن الخطوة الحالية *)
  Last    : INT;
  Batches : INT;
  Stuck   : BOOL;
END_VAR

(* 1. المؤقت يبدأ من الصفر مع كل خطوة جديدة *)
StepT(IN := Step = Last AND Step <> 0, PT := T#20s);
Last := Step;

(* 2. الانتقالات: شرط خروج واحد لكل خطوة *)
CASE Step OF
  0: IF Start THEN Step := 1; END_IF;
  1: IF Level >= 80.0 THEN Step := 2; END_IF;
  2: IF StepT.ET >= T#3s THEN Step := 3; END_IF;
  3: IF Level <= 20.0 THEN Step := 4; END_IF;
  4: Batches := Batches + 1; Step := 0;
END_CASE;

(* 3. الحراسة: خطوة أطول من 20 ثانية تعني عطلاً *)
IF StepT.Q THEN Stuck := TRUE; Step := 0; END_IF;
IF Stop THEN Step := 0; END_IF;
IF Start THEN Stuck := FALSE; END_IF;

Pump := Step = 1;
Valve := Step = 3;
Lamp := Step <> 0;
HiAlm := Stuck;

END_PROGRAM
