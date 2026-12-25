(* ==============================================================
   Lesson 27 · Analogue signal processing
   Idea: the full chain: 4-20 mA current, broken-wire detection per NE43, engineering units, then a filter
   ============================================================== *)
PROGRAM AnalogChain
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;     (* simulates a broken wire *)
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump, Valve, HiAlm : BOOL;
END_VAR
VAR
  mA     : REAL;
  Eng    : REAL;
  Filt   : REAL;
  Bad    : BOOL;
  Alpha  : REAL := 0.05;   (* filter strength: smaller is smoother *)
END_VAR

(* 1. Current from the transmitter; STOP cuts the wire to 0 mA *)
mA := 4.0 + Level * 0.16;
IF Stop THEN mA := 0.0; END_IF;

(* 2. NE43: below 3.6 or above 21 means a bad signal *)
Bad := mA < 3.6 OR mA > 21.0;

(* 3. To engineering units, holding the last good value on a fault *)
IF NOT Bad THEN Eng := (mA - 4.0) / 16.0 * 100.0; END_IF;

(* 4. A first-order filter *)
Filt := Filt + Alpha * (Eng - Filt);

(* 5. Control runs on the filtered value and fails safe on a bad signal *)
IF Filt < 30.0 THEN Pump := TRUE; ELSIF Filt > 85.0 OR Bad THEN Pump := FALSE; END_IF;
Valve := NOT Pump AND Filt > 30.0 AND NOT Bad;
HiAlm := Bad;

END_PROGRAM
