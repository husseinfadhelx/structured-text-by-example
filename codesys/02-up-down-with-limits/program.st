PROGRAM UpDownLimits
VAR_INPUT
  BtnOpen, BtnClose, Stop : BOOL;
  LsOpen, LsClosed        : BOOL;     (* end limits *)
END_VAR
VAR_OUTPUT
  MotUp, MotDown : BOOL;
END_VAR

(* Each limit stops its own direction only *)
MotUp   := (BtnOpen OR MotUp) AND NOT BtnClose AND NOT Stop
           AND NOT LsOpen AND NOT MotDown;
MotDown := (BtnClose OR MotDown) AND NOT BtnOpen AND NOT Stop
           AND NOT LsClosed AND NOT MotUp;

END_PROGRAM
