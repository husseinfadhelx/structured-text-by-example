# 05. Data types

Each value has its type: BOOL for on/off, REAL for measurements, DINT for counting, TIME for durations.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%205%20%C2%B7%20Data%20types%0A%20%20%20Idea%3A%20each%20value%20has%20its%20type%3A%20BOOL%20for%20on%2Foff%2C%20REAL%20for%20measurements%2C%20DINT%20for%20counting%2C%20TIME%20for%20durations%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20TypesTour%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%20REAL%3A%20an%20analogue%20reading%20with%20decimals%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%20%28%2A%20BOOL%3A%20on%20or%20off%20%2A%29%0A%20%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Counter%20%3A%20DINT%3B%20%20%20%20%20%20%20%20%28%2A%20DINT%3A%20it%20accumulates%2C%20so%20never%20INT%20%2A%29%0A%20%20Step%20%20%20%20%3A%20INT%3B%20%20%20%20%20%20%20%20%20%28%2A%20INT%3A%20a%20small%20step%20number%20%2A%29%0A%20%20Bar%20%20%20%20%20%3A%20REAL%3B%0A%20%20Delay%20%20%20%3A%20TIME%20%3A%3D%20T%232s%3B%20%20%20%28%2A%20TIME%3A%20a%20duration%20written%20as%20T%23%20%2A%29%0A%20%20OnTmr%20%20%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%201.%20A%20DINT%20scan%20counter%20%2A%29%0ACounter%20%3A%3D%20Counter%20%2B%201%3B%0A%0A%28%2A%202.%20Level%20converted%20to%20a%200%20to%2016%20bar%20pressure%20%2A%29%0ABar%20%3A%3D%20Level%20%2A%200.16%3B%0A%0A%28%2A%203.%20INT%20keeps%20the%20whole%20part%20only%20%2A%29%0AStep%20%3A%3D%20Bar%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Level%20%3C%2090.0%3B%0A%0A%28%2A%204.%20A%20timer%20takes%20a%20TIME%20value%20%2A%29%0AOnTmr%28IN%20%3A%3D%20Pump%2C%20PT%20%3A%3D%20Delay%29%3B%0ALamp%20%3A%3D%20OnTmr.Q%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%205%20%C2%B7%20%D8%A3%D9%86%D9%88%D8%A7%D8%B9%20%D8%A7%D9%84%D8%A8%D9%8A%D8%A7%D9%86%D8%A7%D8%AA%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D9%84%D9%83%D9%84%20%D9%82%D9%8A%D9%85%D8%A9%20%D9%86%D9%88%D8%B9%D9%87%D8%A7%3A%20BOOL%20%D9%84%D9%84%D8%AA%D8%B4%D8%BA%D9%8A%D9%84%D8%8C%20REAL%20%D9%84%D9%84%D9%82%D9%8A%D8%A7%D8%B3%D8%8C%20DINT%20%D9%84%D9%84%D8%B9%D8%AF%D9%91%D8%8C%20TIME%20%D9%84%D9%84%D8%B2%D9%85%D9%86%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20TypesTour%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%20REAL%3A%20%D9%82%D9%8A%D8%A7%D8%B3%20%D8%AA%D9%86%D8%A7%D8%B8%D8%B1%D9%8A%20%D8%A8%D9%83%D8%B3%D9%88%D8%B1%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%20%28%2A%20BOOL%3A%20%D8%AA%D8%B4%D8%BA%D9%8A%D9%84%20%D8%A3%D9%88%20%D8%A5%D8%B7%D9%81%D8%A7%D8%A1%20%2A%29%0A%20%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Counter%20%3A%20DINT%3B%20%20%20%20%20%20%20%20%28%2A%20DINT%3A%20%D9%8A%D8%AA%D8%B1%D8%A7%D9%83%D9%85%D8%8C%20%D9%81%D9%84%D8%A7%20%D9%86%D8%B3%D8%AA%D8%AE%D8%AF%D9%85%20INT%20%2A%29%0A%20%20Step%20%20%20%20%3A%20INT%3B%20%20%20%20%20%20%20%20%20%28%2A%20INT%3A%20%D8%B1%D9%82%D9%85%20%D8%AE%D8%B7%D9%88%D8%A9%20%D8%B5%D8%BA%D9%8A%D8%B1%20%2A%29%0A%20%20Bar%20%20%20%20%20%3A%20REAL%3B%0A%20%20Delay%20%20%20%3A%20TIME%20%3A%3D%20T%232s%3B%20%20%20%28%2A%20TIME%3A%20%D9%85%D8%AF%D8%A9%20%D8%AA%D9%83%D8%AA%D8%A8%20%D8%A8%D8%A7%D9%84%D8%B5%D9%8A%D8%BA%D8%A9%20T%23%20%2A%29%0A%20%20OnTmr%20%20%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%B9%D8%AF%D9%91%D8%A7%D8%AF%20%D9%85%D8%B3%D8%AD%20%D9%85%D9%86%20%D9%86%D9%88%D8%B9%20DINT%20%2A%29%0ACounter%20%3A%3D%20Counter%20%2B%201%3B%0A%0A%28%2A%202.%20%D8%AA%D8%AD%D9%88%D9%8A%D9%84%20%D8%A7%D9%84%D9%85%D8%B3%D8%AA%D9%88%D9%89%20%D8%A5%D9%84%D9%89%20%D8%B6%D8%BA%D8%B7%200%20%D8%A5%D9%84%D9%89%2016%20bar%20%2A%29%0ABar%20%3A%3D%20Level%20%2A%200.16%3B%0A%0A%28%2A%203.%20INT%20%D9%8A%D8%A3%D8%AE%D8%B0%20%D8%A7%D9%84%D8%AC%D8%B2%D8%A1%20%D8%A7%D9%84%D8%B5%D8%AD%D9%8A%D8%AD%20%D9%81%D9%82%D8%B7%20%2A%29%0AStep%20%3A%3D%20Bar%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Level%20%3C%2090.0%3B%0A%0A%28%2A%204.%20%D9%85%D8%A4%D9%82%D8%AA%20%D9%8A%D8%A3%D8%AE%D8%B0%20%D9%82%D9%8A%D9%85%D8%A9%20%D9%85%D9%86%20%D9%86%D9%88%D8%B9%20TIME%20%2A%29%0AOnTmr%28IN%20%3A%3D%20Pump%2C%20PT%20%3A%3D%20Delay%29%3B%0ALamp%20%3A%3D%20OnTmr.Q%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/data-types-in-structured-text)

Process: Tank

## Try this

1. Run the program, press START and watch Bar and Step in the watch table: Step keeps only the whole number of Bar.
2. Change Counter from DINT to INT and download again: it still works here, but on a real PLC it would wrap negative after 32767.
3. Try Delay : TIME := 5000; and the compiler refuses it: a duration is written T#5s.

## Code

```iecst
(* ==============================================================
   Lesson 5 · Data types
   Idea: each value has its type: BOOL for on/off, REAL for measurements, DINT for counting, TIME for durations
   ============================================================== *)
PROGRAM TypesTour
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;          (* REAL: an analogue reading with decimals *)
END_VAR
VAR_OUTPUT
  Pump : BOOL;           (* BOOL: on or off *)
  Lamp : BOOL;
END_VAR
VAR
  Counter : DINT;        (* DINT: it accumulates, so never INT *)
  Step    : INT;         (* INT: a small step number *)
  Bar     : REAL;
  Delay   : TIME := T#2s;   (* TIME: a duration written as T# *)
  OnTmr   : TON;
END_VAR

(* 1. A DINT scan counter *)
Counter := Counter + 1;

(* 2. Level converted to a 0 to 16 bar pressure *)
Bar := Level * 0.16;

(* 3. INT keeps the whole part only *)
Step := Bar;

Pump := (Start OR Pump) AND NOT Stop AND Level < 90.0;

(* 4. A timer takes a TIME value *)
OnTmr(IN := Pump, PT := Delay);
Lamp := OnTmr.Q;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
