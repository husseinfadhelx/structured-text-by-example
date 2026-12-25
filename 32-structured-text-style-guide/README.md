# 32. Style guide

Names that explain themselves, constants instead of magic numbers, and comments that say why, not what.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2032%20%C2%B7%20Style%20guide%0A%20%20%20Idea%3A%20names%20that%20explain%20themselves%2C%20constants%20instead%20of%20magic%20numbers%2C%20and%20comments%20that%20say%20why%2C%20not%20what%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20PedCrossing%0AVAR_INPUT%0A%20%20PedBtn%20%3A%20BOOL%3B%0A%20%20Night%20%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Red%2C%20Amber%2C%20Green%2C%20Walk%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20%28%2A%20constants%20in%20one%20place%3A%20change%20them%20here%20only%20%2A%29%0A%20%20tMinGreen%20%3A%20TIME%20%3A%3D%20T%236s%3B%0A%20%20tAmber%20%20%20%20%3A%20TIME%20%3A%3D%20T%232s%3B%0A%20%20tWalk%20%20%20%20%20%3A%20TIME%20%3A%3D%20T%235s%3B%0A%20%20%28%2A%20state%20and%20timers%20%2A%29%0A%20%20bRequest%20%20%20%3A%20BOOL%3B%0A%20%20iStep%20%20%20%20%20%20%3A%20INT%3B%0A%20%20fbGreenMin%20%3A%20TON%3B%0A%20%20fbAmber%20%20%20%20%3A%20TON%3B%0A%20%20fbWalk%20%20%20%20%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%20latch%20the%20request%3A%20the%20button%20is%20momentary%20and%20people%20do%20not%20keep%20holding%20it%20%2A%29%0AIF%20PedBtn%20THEN%20bRequest%20%3A%3D%20TRUE%3B%20END_IF%3B%0A%0A%28%2A%20a%20minimum%20green%20protects%20traffic%20from%20constant%20changes%20%2A%29%0AfbGreenMin%28IN%20%3A%3D%20iStep%20%3D%200%2C%20PT%20%3A%3D%20tMinGreen%29%3B%0AfbAmber%28IN%20%3A%3D%20iStep%20%3D%201%2C%20PT%20%3A%3D%20tAmber%29%3B%0AfbWalk%28IN%20%3A%3D%20iStep%20%3D%202%2C%20PT%20%3A%3D%20tWalk%29%3B%0A%0AIF%20iStep%20%3D%200%20AND%20bRequest%20AND%20fbGreenMin.Q%20AND%20NOT%20Night%20THEN%20iStep%20%3A%3D%201%3B%20END_IF%3B%0AIF%20iStep%20%3D%201%20AND%20fbAmber.Q%20THEN%20iStep%20%3A%3D%202%3B%20bRequest%20%3A%3D%20FALSE%3B%20END_IF%3B%0AIF%20iStep%20%3D%202%20AND%20fbWalk.Q%20THEN%20iStep%20%3A%3D%200%3B%20END_IF%3B%0A%0AGreen%20%3A%3D%20iStep%20%3D%200%3B%0AAmber%20%3A%3D%20iStep%20%3D%201%3B%0ARed%20%3A%3D%20iStep%20%3D%202%3B%0AWalk%20%3A%3D%20iStep%20%3D%202%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2032%20%C2%B7%20%D8%AF%D9%84%D9%8A%D9%84%20%D8%A7%D9%84%D8%A3%D8%B3%D9%84%D9%88%D8%A8%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%A3%D8%B3%D9%85%D8%A7%D8%A1%20%D8%AA%D8%B4%D8%B1%D8%AD%20%D9%86%D9%81%D8%B3%D9%87%D8%A7%D8%8C%20%D8%AB%D9%88%D8%A7%D8%A8%D8%AA%20%D8%A8%D8%AF%D9%84%20%D8%A3%D8%B1%D9%82%D8%A7%D9%85%20%D8%B3%D8%AD%D8%B1%D9%8A%D8%A9%D8%8C%20%D9%88%D8%AA%D8%B9%D9%84%D9%8A%D9%82%20%D9%8A%D9%82%D9%88%D9%84%20%D9%84%D9%85%D8%A7%D8%B0%D8%A7%20%D9%84%D8%A7%20%D9%85%D8%A7%D8%B0%D8%A7%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20PedCrossing%0AVAR_INPUT%0A%20%20PedBtn%20%3A%20BOOL%3B%0A%20%20Night%20%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Red%2C%20Amber%2C%20Green%2C%20Walk%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20%28%2A%20%D8%A7%D9%84%D8%AB%D9%88%D8%A7%D8%A8%D8%AA%20%D9%81%D9%8A%20%D9%85%D9%83%D8%A7%D9%86%20%D9%88%D8%A7%D8%AD%D8%AF%3A%20%D8%BA%D9%8A%D9%91%D8%B1%D9%87%D8%A7%20%D9%87%D9%86%D8%A7%20%D9%81%D9%82%D8%B7%20%2A%29%0A%20%20tMinGreen%20%3A%20TIME%20%3A%3D%20T%236s%3B%0A%20%20tAmber%20%20%20%20%3A%20TIME%20%3A%3D%20T%232s%3B%0A%20%20tWalk%20%20%20%20%20%3A%20TIME%20%3A%3D%20T%235s%3B%0A%20%20%28%2A%20%D8%A7%D9%84%D8%AD%D8%A7%D9%84%D8%A9%20%D9%88%D8%A7%D9%84%D9%85%D8%A4%D9%82%D8%AA%D8%A7%D8%AA%20%2A%29%0A%20%20bRequest%20%20%20%3A%20BOOL%3B%0A%20%20iStep%20%20%20%20%20%20%3A%20INT%3B%0A%20%20fbGreenMin%20%3A%20TON%3B%0A%20%20fbAmber%20%20%20%20%3A%20TON%3B%0A%20%20fbWalk%20%20%20%20%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%20%D9%86%D8%AD%D9%81%D8%B8%20%D8%A7%D9%84%D8%B7%D9%84%D8%A8%20%D9%84%D8%A3%D9%86%20%D8%A7%D9%84%D8%B2%D8%B1%20%D9%84%D8%AD%D8%B8%D9%8A%20%D9%88%D8%A7%D9%84%D9%85%D8%B4%D8%A7%D8%A9%20%D9%84%D8%A7%20%D9%8A%D9%86%D8%AA%D8%B8%D8%B1%D9%88%D9%86%20%D8%B6%D8%A7%D8%BA%D8%B7%D9%8A%D9%86%20%2A%29%0AIF%20PedBtn%20THEN%20bRequest%20%3A%3D%20TRUE%3B%20END_IF%3B%0A%0A%28%2A%20%D8%A3%D9%82%D9%84%20%D8%B2%D9%85%D9%86%20%D8%A3%D8%AE%D8%B6%D8%B1%20%D9%8A%D8%AD%D9%85%D9%8A%20%D8%A7%D9%84%D8%B3%D9%8A%D8%A7%D8%B1%D8%A7%D8%AA%20%D9%85%D9%86%20%D8%AA%D8%BA%D9%8A%D9%8A%D8%B1%20%D9%85%D8%AA%D9%83%D8%B1%D8%B1%20%2A%29%0AfbGreenMin%28IN%20%3A%3D%20iStep%20%3D%200%2C%20PT%20%3A%3D%20tMinGreen%29%3B%0AfbAmber%28IN%20%3A%3D%20iStep%20%3D%201%2C%20PT%20%3A%3D%20tAmber%29%3B%0AfbWalk%28IN%20%3A%3D%20iStep%20%3D%202%2C%20PT%20%3A%3D%20tWalk%29%3B%0A%0AIF%20iStep%20%3D%200%20AND%20bRequest%20AND%20fbGreenMin.Q%20AND%20NOT%20Night%20THEN%20iStep%20%3A%3D%201%3B%20END_IF%3B%0AIF%20iStep%20%3D%201%20AND%20fbAmber.Q%20THEN%20iStep%20%3A%3D%202%3B%20bRequest%20%3A%3D%20FALSE%3B%20END_IF%3B%0AIF%20iStep%20%3D%202%20AND%20fbWalk.Q%20THEN%20iStep%20%3A%3D%200%3B%20END_IF%3B%0A%0AGreen%20%3A%3D%20iStep%20%3D%200%3B%0AAmber%20%3A%3D%20iStep%20%3D%201%3B%0ARed%20%3A%3D%20iStep%20%3D%202%3B%0AWalk%20%3A%3D%20iStep%20%3D%202%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/structured-text-style-guide)

Process: Traffic light

## Try this

1. Run the program and tap PED BUTTON: the request is held in bRequest, and after the minimum green it goes amber, then red with walk.
2. Change tWalk to T#8s in its declaration only and download again: the whole program uses the new value.
3. Notice the prefixes: t for time, b for Boolean, i for integer, fb for a block. Read any line and you know each name's type without scrolling up.

## Code

```iecst
(* ==============================================================
   Lesson 32 · Style guide
   Idea: names that explain themselves, constants instead of magic numbers, and comments that say why, not what
   ============================================================== *)
PROGRAM PedCrossing
VAR_INPUT
  PedBtn : BOOL;
  Night  : BOOL;
END_VAR
VAR_OUTPUT
  Red, Amber, Green, Walk : BOOL;
END_VAR
VAR
  (* constants in one place: change them here only *)
  tMinGreen : TIME := T#6s;
  tAmber    : TIME := T#2s;
  tWalk     : TIME := T#5s;
  (* state and timers *)
  bRequest   : BOOL;
  iStep      : INT;
  fbGreenMin : TON;
  fbAmber    : TON;
  fbWalk     : TON;
END_VAR

(* latch the request: the button is momentary and people do not keep holding it *)
IF PedBtn THEN bRequest := TRUE; END_IF;

(* a minimum green protects traffic from constant changes *)
fbGreenMin(IN := iStep = 0, PT := tMinGreen);
fbAmber(IN := iStep = 1, PT := tAmber);
fbWalk(IN := iStep = 2, PT := tWalk);

IF iStep = 0 AND bRequest AND fbGreenMin.Q AND NOT Night THEN iStep := 1; END_IF;
IF iStep = 1 AND fbAmber.Q THEN iStep := 2; bRequest := FALSE; END_IF;
IF iStep = 2 AND fbWalk.Q THEN iStep := 0; END_IF;

Green := iStep = 0;
Amber := iStep = 1;
Red := iStep = 2;
Walk := iStep = 2;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
