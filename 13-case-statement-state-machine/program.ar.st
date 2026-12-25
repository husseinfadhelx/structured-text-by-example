(* ==============================================================
   الدرس 13 · CASE وآلة الحالات
   الفكرة: إشارة مرور: كل حالة تعرف مخارجها والشرط الذي ينقلها للحالة التالية
   ============================================================== *)
PROGRAM TrafficCycle
VAR_INPUT
  PedBtn : BOOL;
  Night  : BOOL;
END_VAR
VAR_OUTPUT
  Red, Amber, Green, Walk : BOOL;
END_VAR
VAR
  State : INT := 0;   (* 0 أخضر، 1 أصفر، 2 أحمر، 3 أحمر وأصفر *)
  T     : TON;        (* مؤقت واحد لزمن كل حالة *)
  Limit : TIME;
END_VAR

(* 1. زمن كل حالة *)
CASE State OF
  0: Limit := T#5s;
  1: Limit := T#2s;
  2: Limit := T#5s;
  3: Limit := T#1s;
END_CASE;

(* 2. عند انتهاء الزمن: الحالة التالية ويُعاد المؤقت *)
T(IN := NOT T.Q, PT := Limit);
IF T.Q THEN
  State := State + 1;
  IF State > 3 THEN State := 0; END_IF;
END_IF;

(* 3. المخارج من الحالة *)
Green := State = 0;
Amber := State = 1 OR State = 3;
Red := State = 2 OR State = 3;
Walk := State = 2;

END_PROGRAM
