# 16. Edge detection

R_TRIG gives a one-scan pulse on the press, so one button toggles and a count goes up by exactly one.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2016%20%C2%B7%20Edge%20detection%0A%20%20%20Idea%3A%20R_TRIG%20gives%20a%20one-scan%20pulse%20on%20the%20press%2C%20so%20one%20button%20toggles%20and%20a%20count%20goes%20up%20by%20exactly%20one%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20EdgeDemo%0AVAR_INPUT%0A%20%20PB1%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Rise%20%20%20%20%3A%20R_TRIG%3B%20%20%20%28%2A%20rising%20edge%3A%20the%20moment%20of%20the%20press%20%2A%29%0A%20%20Fall%20%20%20%20%3A%20F_TRIG%3B%20%20%20%28%2A%20falling%20edge%3A%20the%20moment%20of%20release%20%2A%29%0A%20%20Presses%20%3A%20INT%3B%20%20%20%20%20%20%28%2A%20counts%20presses%20on%20the%20edge%20%2A%29%0A%20%20Scans%20%20%20%3A%20INT%3B%20%20%20%20%20%20%28%2A%20counts%20scans%20held%2C%20no%20edge%20%2A%29%0A%20%20Flash%20%20%20%3A%20TP%3B%0AEND_VAR%0A%0ARise%28CLK%20%3A%3D%20PB1%29%3B%0AFall%28CLK%20%3A%3D%20PB1%29%3B%0A%0A%28%2A%201.%20One%20button%20flips%20L1%20on%20every%20press%20%2A%29%0AIF%20Rise.Q%20THEN%20L1%20%3A%3D%20NOT%20L1%3B%20END_IF%3B%0A%0A%28%2A%202.%20Counting%20on%20the%20edge%20versus%20counting%20the%20level%20%2A%29%0AIF%20Rise.Q%20THEN%20Presses%20%3A%3D%20Presses%20%2B%201%3B%20END_IF%3B%0AIF%20PB1%20THEN%20Scans%20%3A%3D%20Scans%20%2B%201%3B%20END_IF%3B%0AL2%20%3A%3D%20PB1%3B%0A%0A%28%2A%203.%20On%20release%3A%20a%20half-second%20flash%20%2A%29%0AFlash%28IN%20%3A%3D%20Fall.Q%2C%20PT%20%3A%3D%20T%23500ms%29%3B%0AL3%20%3A%3D%20Flash.Q%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2016%20%C2%B7%20%D9%83%D8%B4%D9%81%20%D8%A7%D9%84%D8%AD%D8%A7%D9%81%D8%A9%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20R_TRIG%20%D9%8A%D8%B9%D8%B7%D9%8A%20%D9%86%D8%A8%D8%B6%D8%A9%20%D9%84%D9%85%D8%B3%D8%AD%20%D9%88%D8%A7%D8%AD%D8%AF%20%D8%B9%D9%86%D8%AF%20%D8%A7%D9%84%D8%B6%D8%BA%D8%B7%D8%8C%20%D9%81%D8%B2%D8%B1%20%D9%88%D8%A7%D8%AD%D8%AF%20%D9%8A%D8%B4%D8%BA%D9%91%D9%84%20%D9%88%D9%8A%D8%B7%D9%81%D8%A6%D8%8C%20%D9%88%D8%A7%D9%84%D8%B9%D8%AF%D9%91%20%D9%8A%D8%B2%D9%8A%D8%AF%20%D9%88%D8%A7%D8%AD%D8%AF%D8%A7%D9%8B%20%D9%81%D9%82%D8%B7%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20EdgeDemo%0AVAR_INPUT%0A%20%20PB1%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Rise%20%20%20%20%3A%20R_TRIG%3B%20%20%20%28%2A%20%D8%AD%D8%A7%D9%81%D8%A9%20%D8%B5%D8%A7%D8%B9%D8%AF%D8%A9%3A%20%D9%84%D8%AD%D8%B8%D8%A9%20%D8%A7%D9%84%D8%B6%D8%BA%D8%B7%20%2A%29%0A%20%20Fall%20%20%20%20%3A%20F_TRIG%3B%20%20%20%28%2A%20%D8%AD%D8%A7%D9%81%D8%A9%20%D9%87%D8%A7%D8%A8%D8%B7%D8%A9%3A%20%D9%84%D8%AD%D8%B8%D8%A9%20%D8%A7%D9%84%D8%AA%D8%B1%D9%83%20%2A%29%0A%20%20Presses%20%3A%20INT%3B%20%20%20%20%20%20%28%2A%20%D9%8A%D8%B9%D8%AF%D9%91%20%D8%A7%D9%84%D8%B6%D8%BA%D8%B7%D8%A7%D8%AA%20%D8%A8%D8%A7%D9%84%D8%AD%D8%A7%D9%81%D8%A9%20%2A%29%0A%20%20Scans%20%20%20%3A%20INT%3B%20%20%20%20%20%20%28%2A%20%D9%8A%D8%B9%D8%AF%D9%91%20%D9%85%D8%B3%D8%AD%D8%A7%D8%AA%20%D8%A7%D9%84%D8%B6%D8%BA%D8%B7%20%D8%A8%D9%84%D8%A7%20%D8%AD%D8%A7%D9%81%D8%A9%20%2A%29%0A%20%20Flash%20%20%20%3A%20TP%3B%0AEND_VAR%0A%0ARise%28CLK%20%3A%3D%20PB1%29%3B%0AFall%28CLK%20%3A%3D%20PB1%29%3B%0A%0A%28%2A%201.%20%D8%B2%D8%B1%20%D9%88%D8%A7%D8%AD%D8%AF%20%D9%8A%D9%82%D9%84%D8%A8%20L1%20%D8%B9%D9%86%D8%AF%20%D9%83%D9%84%20%D8%B6%D8%BA%D8%B7%D8%A9%20%2A%29%0AIF%20Rise.Q%20THEN%20L1%20%3A%3D%20NOT%20L1%3B%20END_IF%3B%0A%0A%28%2A%202.%20%D8%A7%D9%84%D9%81%D8%B1%D9%82%20%D8%A8%D9%8A%D9%86%20%D8%A7%D9%84%D8%B9%D8%AF%D9%91%20%D8%A8%D8%A7%D9%84%D8%AD%D8%A7%D9%81%D8%A9%20%D9%88%D8%A7%D9%84%D8%B9%D8%AF%D9%91%20%D8%A8%D9%84%D8%A7%20%D8%AD%D8%A7%D9%81%D8%A9%20%2A%29%0AIF%20Rise.Q%20THEN%20Presses%20%3A%3D%20Presses%20%2B%201%3B%20END_IF%3B%0AIF%20PB1%20THEN%20Scans%20%3A%3D%20Scans%20%2B%201%3B%20END_IF%3B%0AL2%20%3A%3D%20PB1%3B%0A%0A%28%2A%203.%20%D8%B9%D9%86%D8%AF%20%D8%A7%D9%84%D8%AA%D8%B1%D9%83%3A%20%D9%88%D9%85%D9%8A%D8%B6%20%D9%86%D8%B5%D9%81%20%D8%AB%D8%A7%D9%86%D9%8A%D8%A9%20%2A%29%0AFlash%28IN%20%3A%3D%20Fall.Q%2C%20PT%20%3A%3D%20T%23500ms%29%3B%0AL3%20%3A%3D%20Flash.Q%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/edge-detection-r-trig-f-trig)

Process: Trainer (switches and lamps)

## Try this

1. Run the program and give PB1 a short press: L1 lights; press again: it goes dark.
2. Compare Presses with Scans in the watch table: one goes up by 1, the other by tens for a single press.
3. Notice L3 flash the moment you let go.
4. Replace Rise.Q with PB1 in the L1 line and try it: the lamp flickers for as long as the button is held.

## Code

```iecst
(* ==============================================================
   Lesson 16 · Edge detection
   Idea: R_TRIG gives a one-scan pulse on the press, so one button toggles and a count goes up by exactly one
   ============================================================== *)
PROGRAM EdgeDemo
VAR_INPUT
  PB1 : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Rise    : R_TRIG;   (* rising edge: the moment of the press *)
  Fall    : F_TRIG;   (* falling edge: the moment of release *)
  Presses : INT;      (* counts presses on the edge *)
  Scans   : INT;      (* counts scans held, no edge *)
  Flash   : TP;
END_VAR

Rise(CLK := PB1);
Fall(CLK := PB1);

(* 1. One button flips L1 on every press *)
IF Rise.Q THEN L1 := NOT L1; END_IF;

(* 2. Counting on the edge versus counting the level *)
IF Rise.Q THEN Presses := Presses + 1; END_IF;
IF PB1 THEN Scans := Scans + 1; END_IF;
L2 := PB1;

(* 3. On release: a half-second flash *)
Flash(IN := Fall.Q, PT := T#500ms);
L3 := Flash.Q;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
