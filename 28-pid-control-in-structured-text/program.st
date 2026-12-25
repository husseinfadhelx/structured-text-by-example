(* ==============================================================
   Lesson 28 · Closed-loop control
   Idea: a PI controller computes a duty, and the pump is pulsed in proportion to hold the level at the set point
   ============================================================== *)
PROGRAM LevelPI
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump, Valve, Lamp : BOOL;
END_VAR
VAR
  Run   : BOOL;
  SP    : REAL := 60.0;   (* set point % *)
  Kp    : REAL := 8.0;
  Ki    : REAL := 0.4;    (* per second *)
  Err   : REAL;
  Integ : REAL;
  CV    : REAL;           (* output 0 to 100% *)
  Ramp  : REAL;           (* a 0-100 sawtooth every 2 s *)
END_VAR

Run := (Start OR Run) AND NOT Stop;

(* 1. Error and integral, with anti-windup *)
Err := SP - Level;
IF Run AND CV > 0.0 AND CV < 100.0 THEN Integ := Integ + Ki * Err * 0.05; END_IF;
Integ := LIMIT(0.0, Integ, 100.0);

(* 2. A clamped PI output *)
CV := LIMIT(0.0, Kp * Err + Integ, 100.0);

(* 3. Time-proportion: on while CV is above the sawtooth *)
Ramp := Ramp + 2.5;
IF Ramp >= 100.0 THEN Ramp := 0.0; END_IF;
Pump := Run AND CV > Ramp;

(* 4. A steady load: the valve is open while running *)
Valve := Run;
Lamp := Run AND ABS(Err) < 2.0;

END_PROGRAM
