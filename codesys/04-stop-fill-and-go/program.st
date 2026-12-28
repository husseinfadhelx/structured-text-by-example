PROGRAM StopFillGo
VAR_INPUT
  Enable : BOOL;     (* run switch *)
  Prox   : BOOL;     (* container under the valve *)
  Full   : BOOL;     (* level reached *)
END_VAR
VAR_OUTPUT
  Motor     : BOOL;
  FillValve : BOOL;
END_VAR
VAR
  Done : BOOL;       (* this container is filled *)
END_VAR

(* Remember the filled container until it leaves the sensor *)
Done := (Full OR Done) AND Prox;

(* One line per output, so the two can never be on together *)
Motor     := Enable AND (NOT Prox OR Done);
FillValve := Enable AND Prox AND NOT Done;

END_PROGRAM
