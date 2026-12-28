PROGRAM BlinkByCounter
VAR_OUTPUT
  L1 : BOOL;
END_VAR
VAR
  Pulse : TON;
  C     : INT;
END_VAR

(* The PLC repeats the program, so no WHILE is needed *)
Pulse(IN := NOT Pulse.Q, PT := T#500ms);
IF Pulse.Q THEN
  C := (C + 1) MOD 2;
END_IF;
L1 := C = 0;

END_PROGRAM
