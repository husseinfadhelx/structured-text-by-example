# 22. Arrays

A moving average of four readings: what an array and a loop do, written here with four variables.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2022%20%C2%B7%20Arrays%0A%20%20%20Idea%3A%20a%20moving%20average%20of%20four%20readings%3A%20what%20an%20array%20and%20a%20loop%20do%2C%20written%20here%20with%20four%20variables%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20MovingAvg%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%20%3A%20BOOL%3B%0A%20%20Valve%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20%28%2A%20Smp1%20to%20Smp4%20stand%20in%20for%20Samples%20%3A%20ARRAY%5B1..4%5D%20OF%20REAL%20%2A%29%0A%20%20Smp1%2C%20Smp2%2C%20Smp3%2C%20Smp4%20%3A%20REAL%3B%0A%20%20Avg%20%20%20%3A%20REAL%3B%0A%20%20Tick%20%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%201.%20One%20sample%20every%20half%20second%20%2A%29%0ATick%28IN%20%3A%3D%20NOT%20Tick.Q%2C%20PT%20%3A%3D%20T%23500ms%29%3B%0AIF%20Tick.Q%20THEN%0A%20%20%28%2A%202.%20Shift%3A%20the%20oldest%20drops%20out%2C%20the%20newest%20comes%20in%20%2A%29%0A%20%20Smp4%20%3A%3D%20Smp3%3B%0A%20%20Smp3%20%3A%3D%20Smp2%3B%0A%20%20Smp2%20%3A%3D%20Smp1%3B%0A%20%20Smp1%20%3A%3D%20Level%3B%0AEND_IF%3B%0A%0A%28%2A%203.%20The%20average%3A%20with%20an%20array%20this%20is%20a%20FOR%20loop%20over%201%20to%204%20%2A%29%0AAvg%20%3A%3D%20%28Smp1%20%2B%20Smp2%20%2B%20Smp3%20%2B%20Smp4%29%20%2F%204.0%3B%0A%0A%28%2A%204.%20Decide%20on%20the%20average%2C%20not%20on%20the%20raw%20reading%20%2A%29%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Avg%20%3C%2070.0%3B%0AValve%20%3A%3D%20NOT%20Pump%20AND%20Avg%20%3E%2040.0%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2022%20%C2%B7%20%D8%A7%D9%84%D9%85%D8%B5%D9%81%D9%88%D9%81%D8%A7%D8%AA%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D9%85%D8%AA%D9%88%D8%B3%D8%B7%20%D9%85%D8%AA%D8%AD%D8%B1%D9%83%20%D9%84%D8%A3%D8%B1%D8%A8%D8%B9%20%D9%82%D8%B1%D8%A7%D8%A1%D8%A7%D8%AA%3A%20%D9%85%D8%A7%20%D8%AA%D9%81%D8%B9%D9%84%D9%87%20%D9%85%D8%B5%D9%81%D9%88%D9%81%D8%A9%20%D8%A8%D8%AD%D9%84%D9%82%D8%A9%D8%8C%20%D9%85%D9%83%D8%AA%D9%88%D8%A8%D8%A7%D9%8B%20%D9%87%D9%86%D8%A7%20%D8%A8%D8%A3%D8%B1%D8%A8%D8%B9%D8%A9%20%D9%85%D8%AA%D8%BA%D9%8A%D8%B1%D8%A7%D8%AA%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20MovingAvg%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%20%3A%20BOOL%3B%0A%20%20Valve%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20%28%2A%20Smp1%20%D8%A5%D9%84%D9%89%20Smp4%20%D8%AA%D9%82%D9%88%D9%85%20%D9%85%D9%82%D8%A7%D9%85%20Samples%20%3A%20ARRAY%5B1..4%5D%20OF%20REAL%20%2A%29%0A%20%20Smp1%2C%20Smp2%2C%20Smp3%2C%20Smp4%20%3A%20REAL%3B%0A%20%20Avg%20%20%20%3A%20REAL%3B%0A%20%20Tick%20%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%B9%D9%8A%D9%91%D9%86%D8%A9%20%D9%83%D9%84%20%D9%86%D8%B5%D9%81%20%D8%AB%D8%A7%D9%86%D9%8A%D8%A9%20%2A%29%0ATick%28IN%20%3A%3D%20NOT%20Tick.Q%2C%20PT%20%3A%3D%20T%23500ms%29%3B%0AIF%20Tick.Q%20THEN%0A%20%20%28%2A%202.%20%D8%A5%D8%B2%D8%A7%D8%AD%D8%A9%3A%20%D8%A7%D9%84%D8%A3%D9%82%D8%AF%D9%85%20%D9%8A%D8%AE%D8%B1%D8%AC%20%D9%88%D8%A7%D9%84%D8%A3%D8%AD%D8%AF%D8%AB%20%D9%8A%D8%AF%D8%AE%D9%84%20%2A%29%0A%20%20Smp4%20%3A%3D%20Smp3%3B%0A%20%20Smp3%20%3A%3D%20Smp2%3B%0A%20%20Smp2%20%3A%3D%20Smp1%3B%0A%20%20Smp1%20%3A%3D%20Level%3B%0AEND_IF%3B%0A%0A%28%2A%203.%20%D8%A7%D9%84%D9%85%D8%AA%D9%88%D8%B3%D8%B7%3A%20%D9%81%D9%8A%20%D8%A7%D9%84%D9%85%D8%B5%D9%81%D9%88%D9%81%D8%A9%20%D8%AA%D9%83%D9%88%D9%86%20%D8%AD%D9%84%D9%82%D8%A9%20FOR%20%D9%85%D9%86%201%20%D8%A5%D9%84%D9%89%204%20%2A%29%0AAvg%20%3A%3D%20%28Smp1%20%2B%20Smp2%20%2B%20Smp3%20%2B%20Smp4%29%20%2F%204.0%3B%0A%0A%28%2A%204.%20%D8%A7%D9%84%D9%82%D8%B1%D8%A7%D8%B1%20%D8%B9%D9%84%D9%89%20%D8%A7%D9%84%D9%85%D8%AA%D9%88%D8%B3%D8%B7%20%D9%84%D8%A7%20%D8%B9%D9%84%D9%89%20%D8%A7%D9%84%D9%82%D8%B1%D8%A7%D8%A1%D8%A9%20%D8%A7%D9%84%D8%AE%D8%A7%D9%85%20%2A%29%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Avg%20%3C%2070.0%3B%0AValve%20%3A%3D%20NOT%20Pump%20AND%20Avg%20%3E%2040.0%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/arrays-in-structured-text)

Process: Tank

## Try this

1. Run the program and press START.
2. Watch Smp1 to Smp4 in the watch table: values move one slot every half second, as in an array.
3. Compare Level with Avg: the average follows later and smoother.
4. Change T#500ms to T#2s: the average gets slower and the level overshoots 70% before the pump stops.

## Code

```iecst
(* ==============================================================
   Lesson 22 · Arrays
   Idea: a moving average of four readings: what an array and a loop do, written here with four variables
   ============================================================== *)
PROGRAM MovingAvg
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  Valve : BOOL;
END_VAR
VAR
  (* Smp1 to Smp4 stand in for Samples : ARRAY[1..4] OF REAL *)
  Smp1, Smp2, Smp3, Smp4 : REAL;
  Avg   : REAL;
  Tick  : TON;
END_VAR

(* 1. One sample every half second *)
Tick(IN := NOT Tick.Q, PT := T#500ms);
IF Tick.Q THEN
  (* 2. Shift: the oldest drops out, the newest comes in *)
  Smp4 := Smp3;
  Smp3 := Smp2;
  Smp2 := Smp1;
  Smp1 := Level;
END_IF;

(* 3. The average: with an array this is a FOR loop over 1 to 4 *)
Avg := (Smp1 + Smp2 + Smp3 + Smp4) / 4.0;

(* 4. Decide on the average, not on the raw reading *)
Pump := (Start OR Pump) AND NOT Stop AND Avg < 70.0;
Valve := NOT Pump AND Avg > 40.0;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
