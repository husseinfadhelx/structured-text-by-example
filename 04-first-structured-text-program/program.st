(* ==============================================================
   Lesson 4 · Your first program
   Idea: seal-in: a short press starts the pump and it keeps running until STOP
   ============================================================== *)
PROGRAM SealIn
VAR_INPUT
  Start : BOOL;   (* start button, NO *)
  Stop  : BOOL;   (* stop button *)
  Level : REAL;   (* tank level % *)
END_VAR
VAR_OUTPUT
  Pump : BOOL;
  Lamp : BOOL;
END_VAR

(* 1. Seal-in: Pump keeps itself on after the button is released *)
(* 2. STOP and the 95% limit break the circuit *)
Pump := (Start OR Pump) AND NOT Stop AND Level < 95.0;

(* 3. A lamp that shows the pump is running *)
Lamp := Pump;

END_PROGRAM
