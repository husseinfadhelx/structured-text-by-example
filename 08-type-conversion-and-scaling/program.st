(* ==============================================================
   Lesson 8 · Type conversion and scaling
   Idea: from level % to a 4-20 mA signal and on to metres, with LIMIT guarding the range
   ============================================================== *)
PROGRAM Scaling
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  HiAlm : BOOL;
END_VAR
VAR
  mA      : REAL;          (* the signal as the transmitter sends it *)
  Meters  : REAL;          (* in engineering units *)
  Raw     : INT;           (* digital counts, like an input card *)
  EngLo   : REAL := 0.0;
  EngHi   : REAL := 5.0;   (* tank height in metres *)
END_VAR

(* 1. Level % to a 4-20 mA current *)
mA := 4.0 + Level * 0.16;

(* 2. The current to 0-27648 counts (Siemens) *)
Raw := (mA - 4.0) / 16.0 * 27648.0;

(* 3. Counts to metres, then LIMIT keeps it in range *)
Meters := EngLo + Raw / 27648.0 * (EngHi - EngLo);
Meters := LIMIT(EngLo, Meters, EngHi);

Pump := (Start OR Pump) AND NOT Stop AND Meters < 4.5;
HiAlm := Meters > 4.2;

END_PROGRAM
