# Blink without an endless loop

Blink a lamp from a counter. The PLC already repeats the program, so it needs no loop.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=PROGRAM%20BlinkByCounter%0AVAR_OUTPUT%0A%20%20L1%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Pulse%20%3A%20TON%3B%0A%20%20C%20%20%20%20%20%3A%20INT%3B%0AEND_VAR%0A%0A%28%2A%20The%20PLC%20repeats%20the%20program%2C%20so%20no%20WHILE%20is%20needed%20%2A%29%0APulse%28IN%20%3A%3D%20NOT%20Pulse.Q%2C%20PT%20%3A%3D%20T%23500ms%29%3B%0AIF%20Pulse.Q%20THEN%0A%20%20C%20%3A%3D%20%28C%20%2B%201%29%20MOD%202%3B%0AEND_IF%3B%0AL1%20%3A%3D%20C%20%3D%200%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=PROGRAM%20BlinkByCounter%0AVAR_OUTPUT%0A%20%20L1%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Pulse%20%3A%20TON%3B%0A%20%20C%20%20%20%20%20%3A%20INT%3B%0AEND_VAR%0A%0A%28%2A%20The%20PLC%20repeats%20the%20program%2C%20so%20no%20WHILE%20is%20needed%20%2A%29%0APulse%28IN%20%3A%3D%20NOT%20Pulse.Q%2C%20PT%20%3A%3D%20T%23500ms%29%3B%0AIF%20Pulse.Q%20THEN%0A%20%20C%20%3A%3D%20%28C%20%2B%201%29%20MOD%202%3B%0AEND_IF%3B%0AL1%20%3A%3D%20C%20%3D%200%3B%0A%0AEND_PROGRAM)

Process: Trainer (switches and lamps)

## What went wrong in the first version

`WHILE TRUE` never ends, so the scan never finishes and the outputs are never written. If a task watchdog is enabled, it stops the program. This is the habit people bring from Arduino or C.

## What changed

The scan cycle is the loop. A timer gives one pulse every half second and the counter moves once per pulse.

## Try this

1. Run the program and watch L1.
2. Paste `original.st` in the lab and run it: the watchdog reports the endless loop.
3. Make the lamp stay on for one pulse in every four.

## Code

```iecst
PROGRAM BlinkByCounter
VAR_OUTPUT
  L1 : BOOL;
END_VAR
VAR
  Pulse : TON;
  C     : INT;
END_VAR

(* The PLC repeats the program, so no WHILE is needed *)
Pulse(IN := NOT Pulse.Q, PT := T#500ms);
IF Pulse.Q THEN
  C := (C + 1) MOD 2;
END_IF;
L1 := C = 0;

END_PROGRAM
```

The first version, as written in CODESYS: [original.st](original.st)

## بالعربي

<div dir="rtl">

**وميض بدون حلقة لا تنتهي.** حلقة WHILE TRUE لا تنتهي، فلا تكتمل دورة المسح ولا تُكتب المخارج. الحل: دورة المسح نفسها هي الحلقة، والمؤقت يعطي نبضة كل نصف ثانية.

</div>
