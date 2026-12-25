# 03. Program organization units

One TON type, two instances, each with its own memory.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%203%20%C2%B7%20Program%20organization%20units%0A%20%20%20Idea%3A%20one%20TON%20type%2C%20two%20instances%2C%20each%20with%20its%20own%20memory%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20TwoInstances%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20T1%20%3A%20TON%3B%20%20%20%28%2A%20first%20instance%20of%20the%20TON%20block%20%2A%29%0A%20%20T2%20%3A%20TON%3B%20%20%20%28%2A%20second%20instance%3A%20same%20type%2C%20separate%20memory%20%2A%29%0AEND_VAR%0A%0A%28%2A%201.%20Instance%20T1%20counts%202%20s%20while%20S1%20is%20on%20%2A%29%0AT1%28IN%20%3A%3D%20S1%2C%20PT%20%3A%3D%20T%232s%29%3B%0AL1%20%3A%3D%20T1.Q%3B%0A%0A%28%2A%202.%20Instance%20T2%20counts%204%20s%20while%20S2%20is%20on%20%2A%29%0AT2%28IN%20%3A%3D%20S2%2C%20PT%20%3A%3D%20T%234s%29%3B%0AL2%20%3A%3D%20T2.Q%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%203%20%C2%B7%20%D9%88%D8%AD%D8%AF%D8%A7%D8%AA%20%D8%AA%D9%86%D8%B8%D9%8A%D9%85%20%D8%A7%D9%84%D8%A8%D8%B1%D9%86%D8%A7%D9%85%D8%AC%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D9%83%D8%AA%D9%84%D8%A9%20TON%20%D9%88%D8%A7%D8%AD%D8%AF%D8%A9%20%D9%83%D9%86%D9%88%D8%B9%D8%8C%20%D9%88%D9%86%D8%B3%D8%AE%D8%AA%D8%A7%D9%86%20%D9%85%D8%B3%D8%AA%D9%82%D9%84%D8%AA%D8%A7%D9%86%20%D9%84%D9%83%D9%84%20%D9%85%D9%86%D9%87%D9%85%D8%A7%20%D8%B0%D8%A7%D9%83%D8%B1%D8%AA%D9%87%D8%A7%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20TwoInstances%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20T1%20%3A%20TON%3B%20%20%20%28%2A%20%D9%86%D8%B3%D8%AE%D8%A9%20%D8%A3%D9%88%D9%84%D9%89%20%D9%85%D9%86%20%D8%A7%D9%84%D9%83%D8%AA%D9%84%D8%A9%20TON%20%2A%29%0A%20%20T2%20%3A%20TON%3B%20%20%20%28%2A%20%D9%86%D8%B3%D8%AE%D8%A9%20%D8%AB%D8%A7%D9%86%D9%8A%D8%A9%3A%20%D9%86%D9%81%D8%B3%20%D8%A7%D9%84%D9%86%D9%88%D8%B9%20%D9%88%D8%B0%D8%A7%D9%83%D8%B1%D8%A9%20%D9%85%D9%86%D9%81%D8%B5%D9%84%D8%A9%20%2A%29%0AEND_VAR%0A%0A%28%2A%201.%20%D8%A7%D9%84%D9%86%D8%B3%D8%AE%D8%A9%20T1%20%D8%AA%D8%B9%D8%AF%D9%91%20%D8%AB%D8%A7%D9%86%D9%8A%D8%AA%D9%8A%D9%86%20%D8%B9%D9%86%D8%AF%D9%85%D8%A7%20%D9%8A%D8%B9%D9%85%D9%84%20S1%20%2A%29%0AT1%28IN%20%3A%3D%20S1%2C%20PT%20%3A%3D%20T%232s%29%3B%0AL1%20%3A%3D%20T1.Q%3B%0A%0A%28%2A%202.%20%D8%A7%D9%84%D9%86%D8%B3%D8%AE%D8%A9%20T2%20%D8%AA%D8%B9%D8%AF%D9%91%204%20%D8%AB%D9%88%D8%A7%D9%86%D9%8D%20%D8%B9%D9%86%D8%AF%D9%85%D8%A7%20%D9%8A%D8%B9%D9%85%D9%84%20S2%20%2A%29%0AT2%28IN%20%3A%3D%20S2%2C%20PT%20%3A%3D%20T%234s%29%3B%0AL2%20%3A%3D%20T2.Q%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/program-organization-units)

Process: Trainer (switches and lamps)

## Try this

1. Run the program, then turn S1 and S2 on together.
2. Watch T1.ET and T2.ET in the watch table: each instance counts on its own, L1 lights after 2 s and L2 after 4 s.
3. Turn only S1 off: T1 resets while T2 carries on, because each instance has its own memory.

## Code

```iecst
(* ==============================================================
   Lesson 3 · Program organization units
   Idea: one TON type, two instances, each with its own memory
   ============================================================== *)
PROGRAM TwoInstances
VAR_INPUT
  S1, S2 : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2 : BOOL;
END_VAR
VAR
  T1 : TON;   (* first instance of the TON block *)
  T2 : TON;   (* second instance: same type, separate memory *)
END_VAR

(* 1. Instance T1 counts 2 s while S1 is on *)
T1(IN := S1, PT := T#2s);
L1 := T1.Q;

(* 2. Instance T2 counts 4 s while S2 is on *)
T2(IN := S2, PT := T#4s);
L2 := T2.Q;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
