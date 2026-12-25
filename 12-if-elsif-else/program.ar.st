(* ==============================================================
   الدرس 12 · IF و ELSIF و ELSE
   الفكرة: محدِّد أولوية: أول شرط صحيح يفوز والباقي يُتجاهل
   ============================================================== *)
PROGRAM Priority
VAR_INPUT
  S1, S2, S3, S4 : BOOL;   (* S4 أعلى أولوية و S1 أدناها *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR
VAR
  Level : INT;   (* رقم أعلى طلب فعّال *)
END_VAR

(* 1. أول شرط صحيح من الأعلى يحدد Level *)
IF S4 THEN
  Level := 4;
ELSIF S3 THEN
  Level := 3;
ELSIF S2 THEN
  Level := 2;
ELSIF S1 THEN
  Level := 1;
ELSE
  Level := 0;   (* لا طلب *)
END_IF;

(* 2. مصباح واحد فقط يضيء: صاحب الأولوية *)
L1 := Level = 1;
L2 := Level = 2;
L3 := Level = 3;
L4 := Level = 4;

END_PROGRAM
