(* ==============================================================
   Lesson 26 · Alarm management
   Idea: an alarm with delay and deadband, latched until acknowledged, flashing until then and steady after
   ============================================================== *)
PROGRAM AlarmHiLo
VAR_INPUT
  Start : BOOL;    (* also used as the ACK button *)
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump, Valve, Lamp, HiAlm : BOOL;
END_VAR
VAR
  HiOn    : BOOL;          (* condition after the deadband *)
  HiDly   : TON;           (* on-delay *)
  HiLat   : BOOL;          (* latched *)
  HiUnack : BOOL;          (* not yet acknowledged *)
  Blink   : TON;
  Flash   : BOOL;
  AckEdge : R_TRIG;
END_VAR

(* 1. Deadband: on above 80, off only below 75 *)
IF Level > 80.0 THEN HiOn := TRUE; ELSIF Level < 75.0 THEN HiOn := FALSE; END_IF;

(* 2. A 2 s delay against chatter *)
HiDly(IN := HiOn, PT := T#2s);

(* 3. Latch and unacknowledged *)
AckEdge(CLK := Start);
IF HiDly.Q AND NOT HiLat THEN HiLat := TRUE; HiUnack := TRUE; END_IF;
IF AckEdge.Q THEN HiUnack := FALSE; END_IF;
IF NOT HiOn AND NOT HiUnack THEN HiLat := FALSE; END_IF;

(* 4. Flash before acknowledge, steady after *)
Blink(IN := NOT Blink.Q, PT := T#400ms);
IF Blink.Q THEN Flash := NOT Flash; END_IF;
Lamp := HiLat AND (Flash OR NOT HiUnack);
HiAlm := HiLat;

(* 5. The process: fill to 85, then drain to 60 *)
IF Level < 60.0 THEN Pump := TRUE; ELSIF Level > 85.0 THEN Pump := FALSE; END_IF;
Valve := NOT Pump AND NOT Stop;

END_PROGRAM
