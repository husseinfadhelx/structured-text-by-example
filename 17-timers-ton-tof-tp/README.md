# 17. Timers

Three timers side by side: TON delays on, TOF delays off, TP gives a fixed pulse.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2017%20%C2%B7%20Timers%0A%20%20%20Idea%3A%20three%20timers%20side%20by%20side%3A%20TON%20delays%20on%2C%20TOF%20delays%20off%2C%20TP%20gives%20a%20fixed%20pulse%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20ThreeTimers%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%0A%20%20PB1%20%20%20%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20OnDelay%20%20%3A%20TON%3B%0A%20%20OffDelay%20%3A%20TOF%3B%0A%20%20Pulse%20%20%20%20%3A%20TP%3B%0AEND_VAR%0A%0A%28%2A%201.%20TON%3A%20L1%20lights%202%20s%20after%20S1%20goes%20on%20%2A%29%0AOnDelay%28IN%20%3A%3D%20S1%2C%20PT%20%3A%3D%20T%232s%29%3B%0AL1%20%3A%3D%20OnDelay.Q%3B%0A%0A%28%2A%202.%20TOF%3A%20L2%20stays%20on%203%20s%20after%20S2%20goes%20off%20%2A%29%0AOffDelay%28IN%20%3A%3D%20S2%2C%20PT%20%3A%3D%20T%233s%29%3B%0AL2%20%3A%3D%20OffDelay.Q%3B%0A%0A%28%2A%203.%20TP%3A%20a%20press%20on%20PB1%20gives%20a%201.5%20s%20pulse%2C%20however%20long%20you%20hold%20%2A%29%0APulse%28IN%20%3A%3D%20PB1%2C%20PT%20%3A%3D%20T%231500ms%29%3B%0AL3%20%3A%3D%20Pulse.Q%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2017%20%C2%B7%20%D8%A7%D9%84%D9%85%D8%A4%D9%82%D8%AA%D8%A7%D8%AA%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%AB%D9%84%D8%A7%D8%AB%D8%A9%20%D9%85%D8%A4%D9%82%D8%AA%D8%A7%D8%AA%20%D8%AC%D9%86%D8%A8%D8%A7%D9%8B%20%D8%A5%D9%84%D9%89%20%D8%AC%D9%86%D8%A8%3A%20TON%20%D9%8A%D8%A4%D8%AE%D8%B1%20%D8%A7%D9%84%D8%AA%D8%B4%D8%BA%D9%8A%D9%84%D8%8C%20TOF%20%D9%8A%D8%A4%D8%AE%D8%B1%20%D8%A7%D9%84%D8%A5%D8%B7%D9%81%D8%A7%D8%A1%D8%8C%20TP%20%D9%86%D8%A8%D8%B6%D8%A9%20%D8%AB%D8%A7%D8%A8%D8%AA%D8%A9%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20ThreeTimers%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%0A%20%20PB1%20%20%20%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20OnDelay%20%20%3A%20TON%3B%0A%20%20OffDelay%20%3A%20TOF%3B%0A%20%20Pulse%20%20%20%20%3A%20TP%3B%0AEND_VAR%0A%0A%28%2A%201.%20TON%3A%20L1%20%D9%8A%D8%B6%D9%8A%D8%A1%20%D8%A8%D8%B9%D8%AF%20%D8%AB%D8%A7%D9%86%D9%8A%D8%AA%D9%8A%D9%86%20%D9%85%D9%86%20%D8%B1%D9%81%D8%B9%20S1%20%2A%29%0AOnDelay%28IN%20%3A%3D%20S1%2C%20PT%20%3A%3D%20T%232s%29%3B%0AL1%20%3A%3D%20OnDelay.Q%3B%0A%0A%28%2A%202.%20TOF%3A%20L2%20%D9%8A%D8%A8%D9%82%D9%89%203%20%D8%AB%D9%88%D8%A7%D9%86%D9%8D%20%D8%A8%D8%B9%D8%AF%20%D8%A5%D8%B7%D9%81%D8%A7%D8%A1%20S2%20%2A%29%0AOffDelay%28IN%20%3A%3D%20S2%2C%20PT%20%3A%3D%20T%233s%29%3B%0AL2%20%3A%3D%20OffDelay.Q%3B%0A%0A%28%2A%203.%20TP%3A%20%D8%B6%D8%BA%D8%B7%D8%A9%20%D8%B9%D9%84%D9%89%20PB1%20%D8%AA%D8%B9%D8%B7%D9%8A%20%D9%86%D8%A8%D8%B6%D8%A9%201.5%20%D8%AB%D8%A7%D9%86%D9%8A%D8%A9%20%D9%85%D9%87%D9%85%D8%A7%20%D8%B7%D8%A7%D9%84%D8%AA%20%2A%29%0APulse%28IN%20%3A%3D%20PB1%2C%20PT%20%3A%3D%20T%231500ms%29%3B%0AL3%20%3A%3D%20Pulse.Q%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/timers-ton-tof-tp)

Process: Trainer (switches and lamps)

## Try this

1. Run the program and turn S1 on: L1 lights after 2 s while OnDelay.ET counts. Turn it off before 2 s: it never lights.
2. Turn S2 on, then off: L2 stays lit for 3 s after you switch off.
3. Give PB1 a short press, then a long one: the pulse is 1.5 s both times.
4. In the ladder watch the timer boxes and the live ET inside them.

## Code

```iecst
(* ==============================================================
   Lesson 17 · Timers
   Idea: three timers side by side: TON delays on, TOF delays off, TP gives a fixed pulse
   ============================================================== *)
PROGRAM ThreeTimers
VAR_INPUT
  S1, S2 : BOOL;
  PB1    : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  OnDelay  : TON;
  OffDelay : TOF;
  Pulse    : TP;
END_VAR

(* 1. TON: L1 lights 2 s after S1 goes on *)
OnDelay(IN := S1, PT := T#2s);
L1 := OnDelay.Q;

(* 2. TOF: L2 stays on 3 s after S2 goes off *)
OffDelay(IN := S2, PT := T#3s);
L2 := OffDelay.Q;

(* 3. TP: a press on PB1 gives a 1.5 s pulse, however long you hold *)
Pulse(IN := PB1, PT := T#1500ms);
L3 := Pulse.Q;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
