# 13. CASE and a state machine

A traffic light: each state knows its outputs and the condition that moves it on.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2013%20%C2%B7%20CASE%20and%20a%20state%20machine%0A%20%20%20Idea%3A%20a%20traffic%20light%3A%20each%20state%20knows%20its%20outputs%20and%20the%20condition%20that%20moves%20it%20on%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20TrafficCycle%0AVAR_INPUT%0A%20%20PedBtn%20%3A%20BOOL%3B%0A%20%20Night%20%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Red%2C%20Amber%2C%20Green%2C%20Walk%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20State%20%3A%20INT%20%3A%3D%200%3B%20%20%20%28%2A%200%20green%2C%201%20amber%2C%202%20red%2C%203%20red%20and%20amber%20%2A%29%0A%20%20T%20%20%20%20%20%3A%20TON%3B%20%20%20%20%20%20%20%20%28%2A%20one%20timer%20for%20each%20state%27s%20time%20%2A%29%0A%20%20Limit%20%3A%20TIME%3B%0AEND_VAR%0A%0A%28%2A%201.%20How%20long%20each%20state%20lasts%20%2A%29%0ACASE%20State%20OF%0A%20%200%3A%20Limit%20%3A%3D%20T%235s%3B%0A%20%201%3A%20Limit%20%3A%3D%20T%232s%3B%0A%20%202%3A%20Limit%20%3A%3D%20T%235s%3B%0A%20%203%3A%20Limit%20%3A%3D%20T%231s%3B%0AEND_CASE%3B%0A%0A%28%2A%202.%20When%20time%20is%20up%3A%20next%20state%2C%20timer%20restarts%20%2A%29%0AT%28IN%20%3A%3D%20NOT%20T.Q%2C%20PT%20%3A%3D%20Limit%29%3B%0AIF%20T.Q%20THEN%0A%20%20State%20%3A%3D%20State%20%2B%201%3B%0A%20%20IF%20State%20%3E%203%20THEN%20State%20%3A%3D%200%3B%20END_IF%3B%0AEND_IF%3B%0A%0A%28%2A%203.%20Outputs%20from%20the%20state%20%2A%29%0AGreen%20%3A%3D%20State%20%3D%200%3B%0AAmber%20%3A%3D%20State%20%3D%201%20OR%20State%20%3D%203%3B%0ARed%20%3A%3D%20State%20%3D%202%20OR%20State%20%3D%203%3B%0AWalk%20%3A%3D%20State%20%3D%202%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2013%20%C2%B7%20CASE%20%D9%88%D8%A2%D9%84%D8%A9%20%D8%A7%D9%84%D8%AD%D8%A7%D9%84%D8%A7%D8%AA%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%A5%D8%B4%D8%A7%D8%B1%D8%A9%20%D9%85%D8%B1%D9%88%D8%B1%3A%20%D9%83%D9%84%20%D8%AD%D8%A7%D9%84%D8%A9%20%D8%AA%D8%B9%D8%B1%D9%81%20%D9%85%D8%AE%D8%A7%D8%B1%D8%AC%D9%87%D8%A7%20%D9%88%D8%A7%D9%84%D8%B4%D8%B1%D8%B7%20%D8%A7%D9%84%D8%B0%D9%8A%20%D9%8A%D9%86%D9%82%D9%84%D9%87%D8%A7%20%D9%84%D9%84%D8%AD%D8%A7%D9%84%D8%A9%20%D8%A7%D9%84%D8%AA%D8%A7%D9%84%D9%8A%D8%A9%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20TrafficCycle%0AVAR_INPUT%0A%20%20PedBtn%20%3A%20BOOL%3B%0A%20%20Night%20%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Red%2C%20Amber%2C%20Green%2C%20Walk%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20State%20%3A%20INT%20%3A%3D%200%3B%20%20%20%28%2A%200%20%D8%A3%D8%AE%D8%B6%D8%B1%D8%8C%201%20%D8%A3%D8%B5%D9%81%D8%B1%D8%8C%202%20%D8%A3%D8%AD%D9%85%D8%B1%D8%8C%203%20%D8%A3%D8%AD%D9%85%D8%B1%20%D9%88%D8%A3%D8%B5%D9%81%D8%B1%20%2A%29%0A%20%20T%20%20%20%20%20%3A%20TON%3B%20%20%20%20%20%20%20%20%28%2A%20%D9%85%D8%A4%D9%82%D8%AA%20%D9%88%D8%A7%D8%AD%D8%AF%20%D9%84%D8%B2%D9%85%D9%86%20%D9%83%D9%84%20%D8%AD%D8%A7%D9%84%D8%A9%20%2A%29%0A%20%20Limit%20%3A%20TIME%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%B2%D9%85%D9%86%20%D9%83%D9%84%20%D8%AD%D8%A7%D9%84%D8%A9%20%2A%29%0ACASE%20State%20OF%0A%20%200%3A%20Limit%20%3A%3D%20T%235s%3B%0A%20%201%3A%20Limit%20%3A%3D%20T%232s%3B%0A%20%202%3A%20Limit%20%3A%3D%20T%235s%3B%0A%20%203%3A%20Limit%20%3A%3D%20T%231s%3B%0AEND_CASE%3B%0A%0A%28%2A%202.%20%D8%B9%D9%86%D8%AF%20%D8%A7%D9%86%D8%AA%D9%87%D8%A7%D8%A1%20%D8%A7%D9%84%D8%B2%D9%85%D9%86%3A%20%D8%A7%D9%84%D8%AD%D8%A7%D9%84%D8%A9%20%D8%A7%D9%84%D8%AA%D8%A7%D9%84%D9%8A%D8%A9%20%D9%88%D9%8A%D9%8F%D8%B9%D8%A7%D8%AF%20%D8%A7%D9%84%D9%85%D8%A4%D9%82%D8%AA%20%2A%29%0AT%28IN%20%3A%3D%20NOT%20T.Q%2C%20PT%20%3A%3D%20Limit%29%3B%0AIF%20T.Q%20THEN%0A%20%20State%20%3A%3D%20State%20%2B%201%3B%0A%20%20IF%20State%20%3E%203%20THEN%20State%20%3A%3D%200%3B%20END_IF%3B%0AEND_IF%3B%0A%0A%28%2A%203.%20%D8%A7%D9%84%D9%85%D8%AE%D8%A7%D8%B1%D8%AC%20%D9%85%D9%86%20%D8%A7%D9%84%D8%AD%D8%A7%D9%84%D8%A9%20%2A%29%0AGreen%20%3A%3D%20State%20%3D%200%3B%0AAmber%20%3A%3D%20State%20%3D%201%20OR%20State%20%3D%203%3B%0ARed%20%3A%3D%20State%20%3D%202%20OR%20State%20%3D%203%3B%0AWalk%20%3A%3D%20State%20%3D%202%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/case-statement-state-machine)

Process: Traffic light

## Try this

1. Run the program and follow State in the watch table: 0, 1, 2, 3, then back.
2. Notice pedestrians walk only in state 2, while the light is red.
3. Change state 0 to T#10s and download again.
4. In the ladder notice how each CASE arm became a State = n comparison.

## Code

```iecst
(* ==============================================================
   Lesson 13 · CASE and a state machine
   Idea: a traffic light: each state knows its outputs and the condition that moves it on
   ============================================================== *)
PROGRAM TrafficCycle
VAR_INPUT
  PedBtn : BOOL;
  Night  : BOOL;
END_VAR
VAR_OUTPUT
  Red, Amber, Green, Walk : BOOL;
END_VAR
VAR
  State : INT := 0;   (* 0 green, 1 amber, 2 red, 3 red and amber *)
  T     : TON;        (* one timer for each state's time *)
  Limit : TIME;
END_VAR

(* 1. How long each state lasts *)
CASE State OF
  0: Limit := T#5s;
  1: Limit := T#2s;
  2: Limit := T#5s;
  3: Limit := T#1s;
END_CASE;

(* 2. When time is up: next state, timer restarts *)
T(IN := NOT T.Q, PT := Limit);
IF T.Q THEN
  State := State + 1;
  IF State > 3 THEN State := 0; END_IF;
END_IF;

(* 3. Outputs from the state *)
Green := State = 0;
Amber := State = 1 OR State = 3;
Red := State = 2 OR State = 3;
Walk := State = 2;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
