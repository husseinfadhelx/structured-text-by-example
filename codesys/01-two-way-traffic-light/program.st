PROGRAM TwoWayTraffic
VAR_OUTPUT
  R1, Y1, G1 : BOOL;     (* side 1 *)
  R2, Y2, G2 : BOOL;     (* side 2 *)
END_VAR
VAR
  Tick  : TON;
  C1    : INT := 30;     (* seconds left in the cycle *)
  Go2   : BOOL;          (* 30..21: side 2 green *)
  To1   : BOOL;          (* 20..16: change to side 1 *)
  Go1   : BOOL;          (* 15..6: side 1 green *)
  To2   : BOOL;          (* 5..1: change to side 2 *)
END_VAR

(* One pulse per second *)
Tick(IN := NOT Tick.Q, PT := T#1s);
IF Tick.Q THEN
  C1 := C1 - 1;
  IF C1 <= 0 THEN C1 := 30; END_IF;
END_IF;

(* Exactly one phase is true for every count *)
Go2 := C1 > 20;
To1 := C1 <= 20 AND C1 > 15;
Go1 := C1 <= 15 AND C1 > 5;
To2 := C1 <= 5;

R1 := Go2 OR To1;
Y1 := To1 OR To2;
G1 := Go1;
R2 := Go1 OR To2;
Y2 := To1 OR To2;
G2 := Go2;

END_PROGRAM
