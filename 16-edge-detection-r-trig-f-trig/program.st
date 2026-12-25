(* ==============================================================
   Lesson 16 · Edge detection
   Idea: R_TRIG gives a one-scan pulse on the press, so one button toggles and a count goes up by exactly one
   ============================================================== *)
PROGRAM EdgeDemo
VAR_INPUT
  PB1 : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Rise    : R_TRIG;   (* rising edge: the moment of the press *)
  Fall    : F_TRIG;   (* falling edge: the moment of release *)
  Presses : INT;      (* counts presses on the edge *)
  Scans   : INT;      (* counts scans held, no edge *)
  Flash   : TP;
END_VAR

Rise(CLK := PB1);
Fall(CLK := PB1);

(* 1. One button flips L1 on every press *)
IF Rise.Q THEN L1 := NOT L1; END_IF;

(* 2. Counting on the edge versus counting the level *)
IF Rise.Q THEN Presses := Presses + 1; END_IF;
IF PB1 THEN Scans := Scans + 1; END_IF;
L2 := PB1;

(* 3. On release: a half-second flash *)
Flash(IN := Fall.Q, PT := T#500ms);
L3 := Flash.Q;

END_PROGRAM
