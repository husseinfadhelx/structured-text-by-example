# 01. What is ST

Every ST line writes an output from inputs, the same rung you see in Ladder below.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%201%20%C2%B7%20What%20is%20ST%0A%20%20%20Idea%3A%20every%20ST%20line%20writes%20an%20output%20from%20inputs%2C%20the%20same%20rung%20you%20see%20in%20Ladder%20below%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20FirstLook%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%20%20%20%28%2A%20two%20switches%20on%20the%20trainer%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%201.%20The%20lamp%20follows%20the%20switch%3A%20one%20contact%2C%20one%20coil%20%2A%29%0AL1%20%3A%3D%20S1%3B%0A%0A%28%2A%202.%20The%20opposite%3A%20a%20normally%20closed%20contact%20%2A%29%0AL2%20%3A%3D%20NOT%20S1%3B%0A%0A%28%2A%203.%20Both%20at%20once%3A%20two%20contacts%20in%20series%20%2A%29%0AL3%20%3A%3D%20S1%20AND%20S2%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%201%20%C2%B7%20%D9%85%D8%A7%20%D9%87%D9%8A%20ST%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D9%83%D9%84%20%D8%B3%D8%B7%D8%B1%20ST%20%D9%8A%D9%83%D8%AA%D8%A8%20%D9%85%D8%AE%D8%B1%D8%AC%D8%A7%D9%8B%20%D9%85%D9%86%20%D9%85%D8%AF%D8%A7%D8%AE%D9%84%D8%8C%20%D9%88%D9%87%D9%88%20%D9%86%D9%81%D8%B3%20%D8%B3%D8%B7%D8%B1%20Ladder%20%D8%AA%D8%AD%D8%AA%20%D8%A7%D9%84%D9%83%D9%88%D8%AF%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20FirstLook%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%20%20%20%28%2A%20%D9%85%D9%81%D8%AA%D8%A7%D8%AD%D8%A7%D9%86%20%D8%B9%D9%84%D9%89%20%D9%84%D9%88%D8%AD%D8%A9%20%D8%A7%D9%84%D8%AA%D8%AF%D8%B1%D9%8A%D8%A8%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%A7%D9%84%D9%85%D8%B5%D8%A8%D8%A7%D8%AD%20%D9%8A%D8%AA%D8%A8%D8%B9%20%D8%A7%D9%84%D9%85%D9%81%D8%AA%D8%A7%D8%AD%3A%20%D8%AA%D9%85%D8%A7%D8%B3%20%D9%85%D9%81%D8%AA%D9%88%D8%AD%20%D9%88%D9%85%D9%84%D9%81%20%2A%29%0AL1%20%3A%3D%20S1%3B%0A%0A%28%2A%202.%20%D8%A7%D9%84%D8%B9%D9%83%D8%B3%3A%20%D8%AA%D9%85%D8%A7%D8%B3%20%D9%85%D8%BA%D9%84%D9%82%20NC%20%2A%29%0AL2%20%3A%3D%20NOT%20S1%3B%0A%0A%28%2A%203.%20%D8%B4%D8%B1%D8%B7%D8%A7%D9%86%20%D9%85%D8%B9%D8%A7%D9%8B%3A%20%D8%AA%D9%85%D8%A7%D8%B3%D8%A7%D9%86%20%D8%B9%D9%84%D9%89%20%D8%A7%D9%84%D8%AA%D9%88%D8%A7%D9%84%D9%8A%20%2A%29%0AL3%20%3A%3D%20S1%20AND%20S2%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/what-is-structured-text)

Process: Trainer (switches and lamps)

## Try this

1. Run the program and flip switch S1: L1 lights and L2 goes dark.
2. Turn S2 on as well: L3 lights only while both switches are on.
3. Look at the ladder diagram under the code: each ST line became a rung of contacts and a coil, and the green wires follow the power.

## Code

```iecst
(* ==============================================================
   Lesson 1 · What is ST
   Idea: every ST line writes an output from inputs, the same rung you see in Ladder below
   ============================================================== *)
PROGRAM FirstLook
VAR_INPUT
  S1, S2 : BOOL;   (* two switches on the trainer *)
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR

(* 1. The lamp follows the switch: one contact, one coil *)
L1 := S1;

(* 2. The opposite: a normally closed contact *)
L2 := NOT S1;

(* 3. Both at once: two contacts in series *)
L3 := S1 AND S2;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
