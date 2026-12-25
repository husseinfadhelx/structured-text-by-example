# 30. ST on every platform

A program with no vendor quirks is easy to move: see the SCL panel for the Siemens version.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2030%20%C2%B7%20ST%20on%20every%20platform%0A%20%20%20Idea%3A%20a%20program%20with%20no%20vendor%20quirks%20is%20easy%20to%20move%3A%20see%20the%20SCL%20panel%20for%20the%20Siemens%20version%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Portable%0AVAR_INPUT%0A%20%20Start%2C%20Stop%2C%20PE%2C%20Tall%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Belt%2C%20Pusher%2C%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Arrive%20%3A%20R_TRIG%3B%0A%20%20Push%20%20%20%3A%20TP%3B%0A%20%20Jam%20%20%20%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%201.%20IEC%2061131-3%20only%3A%20no%20vendor%20extensions%2C%20so%20little%20changes%20between%20tools%20%2A%29%0ABelt%20%3A%3D%20%28Start%20OR%20Belt%29%20AND%20NOT%20Stop%20AND%20NOT%20Jam.Q%3B%0A%0AArrive%28CLK%20%3A%3D%20PE%29%3B%0APush%28IN%20%3A%3D%20Arrive.Q%20AND%20Tall%2C%20PT%20%3A%3D%20T%23600ms%29%3B%0APusher%20%3A%3D%20Push.Q%3B%0A%0A%28%2A%202.%20A%20jam%3A%20a%20box%20stays%20at%20the%20sensor%20for%206%20s%20%2A%29%0AJam%28IN%20%3A%3D%20PE%20AND%20Belt%2C%20PT%20%3A%3D%20T%236s%29%3B%0ALamp%20%3A%3D%20Jam.Q%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2030%20%C2%B7%20ST%20%D8%B9%D9%86%D8%AF%20%D9%83%D9%84%20%D8%A7%D9%84%D8%B4%D8%B1%D9%83%D8%A7%D8%AA%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%A8%D8%B1%D9%86%D8%A7%D9%85%D8%AC%20%D8%A8%D9%84%D8%A7%20%D8%AE%D8%B5%D8%A7%D8%A6%D8%B5%20%D9%85%D8%B5%D9%86%D9%91%D8%B9%20%D9%8A%D8%B3%D9%87%D9%84%20%D9%86%D9%82%D9%84%D9%87%3A%20%D8%A7%D9%86%D8%B8%D8%B1%20%D9%84%D9%88%D8%AD%D8%A9%20SCL%20%D9%84%D8%AA%D8%B1%D9%89%20%D9%86%D8%B3%D8%AE%D8%A9%20Siemens%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Portable%0AVAR_INPUT%0A%20%20Start%2C%20Stop%2C%20PE%2C%20Tall%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Belt%2C%20Pusher%2C%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Arrive%20%3A%20R_TRIG%3B%0A%20%20Push%20%20%20%3A%20TP%3B%0A%20%20Jam%20%20%20%20%3A%20TON%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D9%81%D9%82%D8%B7%20IEC%2061131-3%3A%20%D8%A8%D9%84%D8%A7%20%D8%A5%D8%B6%D8%A7%D9%81%D8%A7%D8%AA%20%D8%B4%D8%B1%D9%83%D8%A7%D8%AA%D8%8C%20%D9%81%D9%84%D8%A7%20%D9%8A%D8%AA%D8%BA%D9%8A%D8%B1%20%D8%A5%D9%84%D8%A7%20%D8%A7%D9%84%D9%82%D9%84%D9%8A%D9%84%20%D8%A8%D9%8A%D9%86%20%D8%A7%D9%84%D8%A8%D8%B1%D8%A7%D9%85%D8%AC%20%2A%29%0ABelt%20%3A%3D%20%28Start%20OR%20Belt%29%20AND%20NOT%20Stop%20AND%20NOT%20Jam.Q%3B%0A%0AArrive%28CLK%20%3A%3D%20PE%29%3B%0APush%28IN%20%3A%3D%20Arrive.Q%20AND%20Tall%2C%20PT%20%3A%3D%20T%23600ms%29%3B%0APusher%20%3A%3D%20Push.Q%3B%0A%0A%28%2A%202.%20%D8%A7%D9%86%D8%AD%D8%B4%D8%A7%D8%B1%3A%20%D8%B5%D9%86%D8%AF%D9%88%D9%82%20%D9%8A%D8%A8%D9%82%D9%89%20%D8%A3%D9%85%D8%A7%D9%85%20%D8%A7%D9%84%D8%AD%D8%B3%D8%A7%D8%B3%206%20%D8%AB%D9%88%D8%A7%D9%86%D9%8D%20%2A%29%0AJam%28IN%20%3A%3D%20PE%20AND%20Belt%2C%20PT%20%3A%3D%20T%236s%29%3B%0ALamp%20%3A%3D%20Jam.Q%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/structured-text-by-vendor)

Process: Conveyor

## Try this

1. Run the program and press START: the belt runs and the tall boxes are rejected.
2. Look at the export panel: the same program as Siemens SCL, with # on the variables and TON_TIME for the timer.
3. Change T#600ms to T#100ms: the pulse is too short to push the box, so ERR goes up. That tuning depends on the machine, not on the vendor.

## Code

```iecst
(* ==============================================================
   Lesson 30 · ST on every platform
   Idea: a program with no vendor quirks is easy to move: see the SCL panel for the Siemens version
   ============================================================== *)
PROGRAM Portable
VAR_INPUT
  Start, Stop, PE, Tall : BOOL;
END_VAR
VAR_OUTPUT
  Belt, Pusher, Lamp : BOOL;
END_VAR
VAR
  Arrive : R_TRIG;
  Push   : TP;
  Jam    : TON;
END_VAR

(* 1. IEC 61131-3 only: no vendor extensions, so little changes between tools *)
Belt := (Start OR Belt) AND NOT Stop AND NOT Jam.Q;

Arrive(CLK := PE);
Push(IN := Arrive.Q AND Tall, PT := T#600ms);
Pusher := Push.Q;

(* 2. A jam: a box stays at the sensor for 6 s *)
Jam(IN := PE AND Belt, PT := T#6s);
Lamp := Jam.Q;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
