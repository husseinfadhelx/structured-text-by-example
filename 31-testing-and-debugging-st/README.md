# 31. Testing and debugging

This program has a deliberate bug: find it with the simulation and the watch table before it reaches site.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2031%20%C2%B7%20Testing%20and%20debugging%0A%20%20%20Idea%3A%20this%20program%20has%20a%20deliberate%20bug%3A%20find%20it%20with%20the%20simulation%20and%20the%20watch%20table%20before%20it%20reaches%20site%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20FindTheBug%0AVAR_INPUT%0A%20%20BtnOpen%2C%20BtnClose%20%3A%20BOOL%3B%0A%20%20LsOpen%2C%20LsClosed%20%20%3A%20BOOL%3B%0A%20%20Beam%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20MotUp%2C%20MotDown%2C%20Beacon%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Warn%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%201.%20One%20second%20of%20warning%20before%20any%20movement%20%2A%29%0AWarn%28IN%20%3A%3D%20BtnOpen%20OR%20BtnClose%20OR%20MotUp%20OR%20MotDown%2C%20PT%20%3A%3D%20T%231s%29%3B%0ABeacon%20%3A%3D%20BtnOpen%20OR%20BtnClose%20OR%20MotUp%20OR%20MotDown%3B%0A%0A%28%2A%202.%20Up%20%2A%29%0AMotUp%20%3A%3D%20%28%28BtnOpen%20AND%20Warn.Q%29%20OR%20MotUp%29%20AND%20NOT%20LsOpen%20AND%20NOT%20MotDown%3B%0A%0A%28%2A%203.%20Down%3A%20a%20safety%20condition%20is%20missing%20here%20%2A%29%0AMotDown%20%3A%3D%20%28%28BtnClose%20AND%20Warn.Q%29%20OR%20MotDown%29%20AND%20NOT%20LsClosed%20AND%20NOT%20MotUp%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2031%20%C2%B7%20%D8%A7%D9%84%D8%A7%D8%AE%D8%AA%D8%A8%D8%A7%D8%B1%20%D9%88%D8%A5%D9%8A%D8%AC%D8%A7%D8%AF%20%D8%A7%D9%84%D8%A3%D8%AE%D8%B7%D8%A7%D8%A1%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D9%81%D9%8A%20%D9%87%D8%B0%D8%A7%20%D8%A7%D9%84%D8%A8%D8%B1%D9%86%D8%A7%D9%85%D8%AC%20%D8%AE%D8%B7%D8%A3%20%D9%85%D9%82%D8%B5%D9%88%D8%AF%3A%20%D8%A7%D8%B9%D8%AB%D8%B1%20%D8%B9%D9%84%D9%8A%D9%87%20%D8%A8%D8%A7%D9%84%D9%85%D8%AD%D8%A7%D9%83%D8%A7%D8%A9%20%D9%88%D8%AC%D8%AF%D9%88%D9%84%20%D8%A7%D9%84%D9%85%D8%B1%D8%A7%D9%82%D8%A8%D8%A9%20%D9%82%D8%A8%D9%84%20%D8%A3%D9%86%20%D9%8A%D8%B5%D9%84%20%D9%84%D9%84%D9%85%D9%88%D9%82%D8%B9%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20FindTheBug%0AVAR_INPUT%0A%20%20BtnOpen%2C%20BtnClose%20%3A%20BOOL%3B%0A%20%20LsOpen%2C%20LsClosed%20%20%3A%20BOOL%3B%0A%20%20Beam%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20MotUp%2C%20MotDown%2C%20Beacon%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Warn%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%AA%D8%AD%D8%B0%D9%8A%D8%B1%20%D8%AB%D8%A7%D9%86%D9%8A%D8%A9%20%D9%88%D8%A7%D8%AD%D8%AF%D8%A9%20%D9%82%D8%A8%D9%84%20%D8%A3%D9%8A%20%D8%AD%D8%B1%D9%83%D8%A9%20%2A%29%0AWarn%28IN%20%3A%3D%20BtnOpen%20OR%20BtnClose%20OR%20MotUp%20OR%20MotDown%2C%20PT%20%3A%3D%20T%231s%29%3B%0ABeacon%20%3A%3D%20BtnOpen%20OR%20BtnClose%20OR%20MotUp%20OR%20MotDown%3B%0A%0A%28%2A%202.%20%D8%A7%D9%84%D8%B5%D8%B9%D9%88%D8%AF%20%2A%29%0AMotUp%20%3A%3D%20%28%28BtnOpen%20AND%20Warn.Q%29%20OR%20MotUp%29%20AND%20NOT%20LsOpen%20AND%20NOT%20MotDown%3B%0A%0A%28%2A%203.%20%D8%A7%D9%84%D9%86%D8%B2%D9%88%D9%84%3A%20%D9%87%D9%86%D8%A7%D9%83%20%D8%B4%D8%B1%D8%B7%20%D8%A3%D9%85%D8%A7%D9%86%20%D9%85%D9%81%D9%82%D9%88%D8%AF%20%D9%87%D9%86%D8%A7%20%2A%29%0AMotDown%20%3A%3D%20%28%28BtnClose%20AND%20Warn.Q%29%20OR%20MotDown%29%20AND%20NOT%20LsClosed%20AND%20NOT%20MotUp%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/testing-and-debugging-st)

Process: Roller door

## Try this

1. Run the program and hold OPEN for a second: the beacon lights, then the door rises.
2. Hold CLOSE, and while it comes down turn on "car in doorway": the door keeps going and CRUSH appears. That is the bug.
3. In the watch table notice Beam = TRUE while MotDown is still TRUE.
4. Fix it by adding AND NOT Beam to the MotDown line, and test again.

## Code

```iecst
(* ==============================================================
   Lesson 31 · Testing and debugging
   Idea: this program has a deliberate bug: find it with the simulation and the watch table before it reaches site
   ============================================================== *)
PROGRAM FindTheBug
VAR_INPUT
  BtnOpen, BtnClose : BOOL;
  LsOpen, LsClosed  : BOOL;
  Beam : BOOL;
END_VAR
VAR_OUTPUT
  MotUp, MotDown, Beacon : BOOL;
END_VAR
VAR
  Warn : TON;
END_VAR

(* 1. One second of warning before any movement *)
Warn(IN := BtnOpen OR BtnClose OR MotUp OR MotDown, PT := T#1s);
Beacon := BtnOpen OR BtnClose OR MotUp OR MotDown;

(* 2. Up *)
MotUp := ((BtnOpen AND Warn.Q) OR MotUp) AND NOT LsOpen AND NOT MotDown;

(* 3. Down: a safety condition is missing here *)
MotDown := ((BtnClose AND Warn.Q) OR MotDown) AND NOT LsClosed AND NOT MotUp;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
