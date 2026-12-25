(* ==============================================================
   Lesson 7 · Literals
   Idea: the same number written 10, 16#A or 2#1010, shown as a binary counter on the lamps
   ============================================================== *)
PROGRAM Literals
VAR_INPUT
  S1 : BOOL;     (* run the counter *)
  PB2 : BOOL;    (* reset *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR
VAR
  Count  : INT;
  Limit  : INT := 2#1111;   (* 15 in binary *)
  Ten    : INT := 16#A;     (* 10 in hex *)
  Bit1, Bit2, Bit3 : INT;
  Tick   : TON;
END_VAR

(* 1. A pulse every half second, from the time literal T#500ms *)
Tick(IN := S1 AND NOT Tick.Q, PT := T#500ms);
IF Tick.Q THEN Count := Count + 1; END_IF;
IF Count > Limit OR PB2 THEN Count := 0; END_IF;

(* 2. Split the number into bits: integer division, then MOD *)
Bit1 := Count / 2;
Bit2 := Count / 4;
Bit3 := Count / 8;
L1 := Count MOD 2 = 1;
L2 := Bit1 MOD 2 = 1;
L3 := Bit2 MOD 2 = 1;
L4 := Bit3 MOD 2 = 1;

END_PROGRAM
