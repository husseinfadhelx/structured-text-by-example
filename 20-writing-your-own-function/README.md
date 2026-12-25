# 20. Writing a function

A function is one formula called for every signal; here it is written out for three signals to show what it saves.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2020%20%C2%B7%20Writing%20a%20function%0A%20%20%20Idea%3A%20a%20function%20is%20one%20formula%20called%20for%20every%20signal%3B%20here%20it%20is%20written%20out%20for%20three%20signals%20to%20show%20what%20it%20saves%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20ScaleInline%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%20%3A%20BOOL%3B%0A%20%20HiAlm%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20%28%2A%20raw%20inputs%20from%20three%20transmitters%20on%20the%20same%20tank%20%2A%29%0A%20%20RawLevel%2C%20RawTemp%2C%20RawPress%20%3A%20REAL%3B%0A%20%20Percent%2C%20DegC%2C%20Bar%20%3A%20REAL%3B%0AEND_VAR%0A%0A%28%2A%201.%20Raw%20signals%200%20to%2027648%20%2A%29%0ARawLevel%20%3A%3D%20Level%20%2A%20276.48%3B%0ARawTemp%20%3A%3D%2013824.0%20%2B%20Level%20%2A%2050.0%3B%0ARawPress%20%3A%3D%20Level%20%2A%20200.0%3B%0A%0A%28%2A%202.%20The%20same%20formula%20three%20times%3A%20this%20is%20what%20FUNCTION%20Scale%20saves%20%2A%29%0A%28%2A%20Out%20%3A%3D%20Lo%20%2B%20Raw%20%2F%2027648%20%2A%20%28Hi%20-%20Lo%29%20%2A%29%0APercent%20%3A%3D%200.0%20%2B%20RawLevel%20%2F%2027648.0%20%2A%20%28100.0%20-%200.0%29%3B%0ADegC%20%3A%3D%20-20.0%20%2B%20RawTemp%20%2F%2027648.0%20%2A%20%28120.0%20-%20-20.0%29%3B%0ABar%20%3A%3D%200.0%20%2B%20RawPress%20%2F%2027648.0%20%2A%20%2810.0%20-%200.0%29%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Percent%20%3C%2090.0%3B%0AHiAlm%20%3A%3D%20DegC%20%3E%2090.0%20OR%20Bar%20%3E%206.0%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2020%20%C2%B7%20%D9%83%D8%AA%D8%A7%D8%A8%D8%A9%20%D8%AF%D8%A7%D9%84%D8%A9%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%A7%D9%84%D8%AF%D8%A7%D9%84%D8%A9%20%D8%B5%D9%8A%D8%BA%D8%A9%20%D9%88%D8%A7%D8%AD%D8%AF%D8%A9%20%D8%AA%D9%8F%D8%B3%D8%AA%D8%AF%D8%B9%D9%89%20%D9%84%D9%83%D9%84%20%D9%82%D9%8A%D8%A7%D8%B3%D8%9B%20%D9%87%D9%86%D8%A7%20%D9%86%D9%83%D8%AA%D8%A8%D9%87%D8%A7%20%D9%85%D8%B1%D8%A9%20%D9%84%D8%AB%D9%84%D8%A7%D8%AB%20%D8%A5%D8%B4%D8%A7%D8%B1%D8%A7%D8%AA%20%D9%84%D9%86%D8%B1%D9%89%20%D9%85%D8%A7%20%D8%AA%D8%AE%D8%AA%D8%B5%D8%B1%D9%87%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20ScaleInline%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%20%3A%20BOOL%3B%0A%20%20HiAlm%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20%28%2A%20%D9%85%D8%AF%D8%A7%D8%AE%D9%84%20%D9%88%D9%87%D9%85%D9%8A%D8%A9%20%D9%84%D8%AB%D9%84%D8%A7%D8%AB%D8%A9%20%D9%85%D8%B1%D8%B3%D9%84%D8%A7%D8%AA%20%D9%85%D9%86%20%D9%86%D9%81%D8%B3%20%D8%A7%D9%84%D8%AE%D8%B2%D8%A7%D9%86%20%2A%29%0A%20%20RawLevel%2C%20RawTemp%2C%20RawPress%20%3A%20REAL%3B%0A%20%20Percent%2C%20DegC%2C%20Bar%20%3A%20REAL%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%A7%D9%84%D8%A5%D8%B4%D8%A7%D8%B1%D8%A7%D8%AA%20%D8%A7%D9%84%D8%AE%D8%A7%D9%85%200%20%D8%A5%D9%84%D9%89%2027648%20%2A%29%0ARawLevel%20%3A%3D%20Level%20%2A%20276.48%3B%0ARawTemp%20%3A%3D%2013824.0%20%2B%20Level%20%2A%2050.0%3B%0ARawPress%20%3A%3D%20Level%20%2A%20200.0%3B%0A%0A%28%2A%202.%20%D9%86%D9%81%D8%B3%20%D8%A7%D9%84%D8%B5%D9%8A%D8%BA%D8%A9%20%D8%AB%D9%84%D8%A7%D8%AB%20%D9%85%D8%B1%D8%A7%D8%AA%3A%20%D9%87%D8%B0%D8%A7%20%D9%85%D8%A7%20%D8%AA%D8%AE%D8%AA%D8%B5%D8%B1%D9%87%20FUNCTION%20Scale%20%2A%29%0A%28%2A%20Out%20%3A%3D%20Lo%20%2B%20Raw%20%2F%2027648%20%2A%20%28Hi%20-%20Lo%29%20%2A%29%0APercent%20%3A%3D%200.0%20%2B%20RawLevel%20%2F%2027648.0%20%2A%20%28100.0%20-%200.0%29%3B%0ADegC%20%3A%3D%20-20.0%20%2B%20RawTemp%20%2F%2027648.0%20%2A%20%28120.0%20-%20-20.0%29%3B%0ABar%20%3A%3D%200.0%20%2B%20RawPress%20%2F%2027648.0%20%2A%20%2810.0%20-%200.0%29%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Percent%20%3C%2090.0%3B%0AHiAlm%20%3A%3D%20DegC%20%3E%2090.0%20OR%20Bar%20%3E%206.0%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/writing-your-own-function)

Process: Tank

## Try this

1. Run the program, press START and watch Percent, DegC and Bar follow the level.
2. Notice the same formula written three times; on a real PLC it becomes FUNCTION Scale, called three times.
3. Change the temperature span 120.0 to 200.0 in the second line only, and notice you edited one place out of three: that is the mistake a function prevents.

## Code

```iecst
(* ==============================================================
   Lesson 20 · Writing a function
   Idea: a function is one formula called for every signal; here it is written out for three signals to show what it saves
   ============================================================== *)
PROGRAM ScaleInline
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
  (* raw inputs from three transmitters on the same tank *)
  RawLevel, RawTemp, RawPress : REAL;
  Percent, DegC, Bar : REAL;
END_VAR

(* 1. Raw signals 0 to 27648 *)
RawLevel := Level * 276.48;
RawTemp := 13824.0 + Level * 50.0;
RawPress := Level * 200.0;

(* 2. The same formula three times: this is what FUNCTION Scale saves *)
(* Out := Lo + Raw / 27648 * (Hi - Lo) *)
Percent := 0.0 + RawLevel / 27648.0 * (100.0 - 0.0);
DegC := -20.0 + RawTemp / 27648.0 * (120.0 - -20.0);
Bar := 0.0 + RawPress / 27648.0 * (10.0 - 0.0);

Pump := (Start OR Pump) AND NOT Stop AND Percent < 90.0;
HiAlm := DegC > 90.0 OR Bar > 6.0;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
