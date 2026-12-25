# 11. Standard functions

ABS for deviation, SQRT for flow, MIN and MAX to track peaks, LIMIT to clamp a command.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2011%20%C2%B7%20Standard%20functions%0A%20%20%20Idea%3A%20ABS%20for%20deviation%2C%20SQRT%20for%20flow%2C%20MIN%20and%20MAX%20to%20track%20peaks%2C%20LIMIT%20to%20clamp%20a%20command%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20StdFunctions%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%20%3A%20BOOL%3B%0A%20%20Valve%20%3A%20BOOL%3B%0A%20%20Lamp%20%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20SetPoint%20%3A%20REAL%20%3A%3D%2050.0%3B%0A%20%20Error%20%20%20%20%3A%20REAL%3B%0A%20%20AbsError%20%3A%20REAL%3B%0A%20%20Flow%20%20%20%20%20%3A%20REAL%3B%0A%20%20Peak%20%20%20%20%20%3A%20REAL%3B%0A%20%20Lowest%20%20%20%3A%20REAL%20%3A%3D%20100.0%3B%0A%20%20Command%20%20%3A%20REAL%3B%0AEND_VAR%0A%0A%28%2A%201.%20ABS%3A%20how%20far%20from%20the%20target%2C%20either%20side%20%2A%29%0AError%20%3A%3D%20SetPoint%20-%20Level%3B%0AAbsError%20%3A%3D%20ABS%28Error%29%3B%0A%0A%28%2A%202.%20SQRT%3A%20flow%20through%20an%20orifice%20follows%20the%20square%20root%20of%20head%20%2A%29%0AFlow%20%3A%3D%2012.0%20%2A%20SQRT%28Level%29%3B%0A%0A%28%2A%203.%20MAX%20and%20MIN%3A%20highest%20and%20lowest%20level%20since%20start%20%2A%29%0APeak%20%3A%3D%20MAX%28Peak%2C%20Level%29%3B%0ALowest%20%3A%3D%20MIN%28Lowest%2C%20Level%29%3B%0A%0A%28%2A%204.%20LIMIT%3A%20a%20command%20clamped%20to%200%20to%20100%20%2A%29%0ACommand%20%3A%3D%20LIMIT%280.0%2C%20Error%20%2A%204.0%2C%20100.0%29%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Command%20%3E%200.0%3B%0AValve%20%3A%3D%20Level%20%3E%20SetPoint%20%2B%2015.0%3B%0ALamp%20%3A%3D%20AbsError%20%3C%205.0%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2011%20%C2%B7%20%D8%A7%D9%84%D8%AF%D9%88%D8%A7%D9%84%20%D8%A7%D9%84%D9%82%D9%8A%D8%A7%D8%B3%D9%8A%D8%A9%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20ABS%20%D9%84%D9%84%D8%A7%D9%86%D8%AD%D8%B1%D8%A7%D9%81%D8%8C%20SQRT%20%D9%84%D9%84%D8%AA%D8%AF%D9%81%D9%82%D8%8C%20MIN%20%D9%88%20MAX%20%D9%84%D8%AA%D8%AA%D8%A8%D8%B9%20%D8%A7%D9%84%D9%82%D9%85%D8%A9%D8%8C%20LIMIT%20%D9%84%D8%AD%D8%B5%D8%B1%20%D8%A7%D9%84%D8%A3%D9%85%D8%B1%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20StdFunctions%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%20%3A%20BOOL%3B%0A%20%20Valve%20%3A%20BOOL%3B%0A%20%20Lamp%20%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20SetPoint%20%3A%20REAL%20%3A%3D%2050.0%3B%0A%20%20Error%20%20%20%20%3A%20REAL%3B%0A%20%20AbsError%20%3A%20REAL%3B%0A%20%20Flow%20%20%20%20%20%3A%20REAL%3B%0A%20%20Peak%20%20%20%20%20%3A%20REAL%3B%0A%20%20Lowest%20%20%20%3A%20REAL%20%3A%3D%20100.0%3B%0A%20%20Command%20%20%3A%20REAL%3B%0AEND_VAR%0A%0A%28%2A%201.%20ABS%3A%20%D9%83%D9%85%20%D9%86%D8%AD%D9%86%20%D8%A8%D8%B9%D9%8A%D8%AF%D9%88%D9%86%20%D8%B9%D9%86%20%D8%A7%D9%84%D9%87%D8%AF%D9%81%20%D8%A8%D8%BA%D8%B6%20%D8%A7%D9%84%D9%86%D8%B8%D8%B1%20%D8%B9%D9%86%20%D8%A7%D9%84%D8%A7%D8%AA%D8%AC%D8%A7%D9%87%20%2A%29%0AError%20%3A%3D%20SetPoint%20-%20Level%3B%0AAbsError%20%3A%3D%20ABS%28Error%29%3B%0A%0A%28%2A%202.%20SQRT%3A%20%D8%A7%D9%84%D8%AA%D8%AF%D9%81%D9%82%20%D8%B9%D8%A8%D8%B1%20%D9%81%D8%AA%D8%AD%D8%A9%20%D9%8A%D8%AA%D8%A8%D8%B9%20%D8%A7%D9%84%D8%AC%D8%B0%D8%B1%20%D8%A7%D9%84%D8%AA%D8%B1%D8%A8%D9%8A%D8%B9%D9%8A%20%D9%84%D9%84%D8%A7%D8%B1%D8%AA%D9%81%D8%A7%D8%B9%20%2A%29%0AFlow%20%3A%3D%2012.0%20%2A%20SQRT%28Level%29%3B%0A%0A%28%2A%203.%20MAX%20%D9%88%20MIN%3A%20%D8%A3%D8%B9%D9%84%D9%89%20%D9%88%D8%A3%D8%AF%D9%86%D9%89%20%D9%85%D8%B3%D8%AA%D9%88%D9%89%20%D9%85%D9%86%D8%B0%20%D8%A7%D9%84%D8%AA%D8%B4%D8%BA%D9%8A%D9%84%20%2A%29%0APeak%20%3A%3D%20MAX%28Peak%2C%20Level%29%3B%0ALowest%20%3A%3D%20MIN%28Lowest%2C%20Level%29%3B%0A%0A%28%2A%204.%20LIMIT%3A%20%D8%A3%D9%85%D8%B1%20%D9%85%D8%AD%D8%B5%D9%88%D8%B1%20%D8%A8%D9%8A%D9%86%200%20%D9%88%20100%20%2A%29%0ACommand%20%3A%3D%20LIMIT%280.0%2C%20Error%20%2A%204.0%2C%20100.0%29%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Command%20%3E%200.0%3B%0AValve%20%3A%3D%20Level%20%3E%20SetPoint%20%2B%2015.0%3B%0ALamp%20%3A%3D%20AbsError%20%3C%205.0%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/standard-functions-st)

Process: Tank

## Try this

1. Run the program, press START and watch Error and AbsError: the first changes sign, the second stays positive.
2. The lamp lights while the level is within 5 of 50%.
3. Watch Command: it never goes above 100 or below 0, whatever the error.
4. Change SetPoint to 30.0 and download again.

## Code

```iecst
(* ==============================================================
   Lesson 11 · Standard functions
   Idea: ABS for deviation, SQRT for flow, MIN and MAX to track peaks, LIMIT to clamp a command
   ============================================================== *)
PROGRAM StdFunctions
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  Valve : BOOL;
  Lamp  : BOOL;
END_VAR
VAR
  SetPoint : REAL := 50.0;
  Error    : REAL;
  AbsError : REAL;
  Flow     : REAL;
  Peak     : REAL;
  Lowest   : REAL := 100.0;
  Command  : REAL;
END_VAR

(* 1. ABS: how far from the target, either side *)
Error := SetPoint - Level;
AbsError := ABS(Error);

(* 2. SQRT: flow through an orifice follows the square root of head *)
Flow := 12.0 * SQRT(Level);

(* 3. MAX and MIN: highest and lowest level since start *)
Peak := MAX(Peak, Level);
Lowest := MIN(Lowest, Level);

(* 4. LIMIT: a command clamped to 0 to 100 *)
Command := LIMIT(0.0, Error * 4.0, 100.0);

Pump := (Start OR Pump) AND NOT Stop AND Command > 0.0;
Valve := Level > SetPoint + 15.0;
Lamp := AbsError < 5.0;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
