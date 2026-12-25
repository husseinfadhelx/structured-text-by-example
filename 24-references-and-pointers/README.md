# 24. References and pointers

Pick the target by a number instead of a pointer: one command goes to the lamp that Index selects.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2024%20%C2%B7%20References%20and%20pointers%0A%20%20%20Idea%3A%20pick%20the%20target%20by%20a%20number%20instead%20of%20a%20pointer%3A%20one%20command%20goes%20to%20the%20lamp%20that%20Index%20selects%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20SelectNotPoint%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20target%20number%20in%20binary%3A%200%20to%203%20%2A%29%0A%20%20S4%20%20%20%20%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20the%20command%20itself%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%2C%20L4%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Index%20%3A%20INT%3B%0AEND_VAR%0A%0A%28%2A%201.%20Index%20from%20two%20switches%20%2A%29%0AIndex%20%3A%3D%200%3B%0AIF%20S1%20THEN%20Index%20%3A%3D%20Index%20%2B%201%3B%20END_IF%3B%0AIF%20S2%20THEN%20Index%20%3A%3D%20Index%20%2B%202%3B%20END_IF%3B%0A%0A%28%2A%202.%20Instead%20of%20a%20pointer%20to%20a%20lamp%3A%20CASE%20routes%20the%20command%20to%20the%20right%20target%20only%20%2A%29%0AL1%20%3A%3D%20FALSE%3B%20L2%20%3A%3D%20FALSE%3B%20L3%20%3A%3D%20FALSE%3B%20L4%20%3A%3D%20FALSE%3B%0ACASE%20Index%20OF%0A%20%200%3A%20L1%20%3A%3D%20S4%3B%0A%20%201%3A%20L2%20%3A%3D%20S4%3B%0A%20%202%3A%20L3%20%3A%3D%20S4%3B%0A%20%203%3A%20L4%20%3A%3D%20S4%3B%0AEND_CASE%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2024%20%C2%B7%20%D8%A7%D9%84%D9%85%D8%B1%D8%A7%D8%AC%D8%B9%20%D9%88%D8%A7%D9%84%D9%85%D8%A4%D8%B4%D8%B1%D8%A7%D8%AA%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%A7%D8%AE%D8%AA%D9%8A%D8%A7%D8%B1%20%D8%A7%D9%84%D9%87%D8%AF%D9%81%20%D8%A8%D8%B1%D9%82%D9%85%20%D8%A8%D8%AF%D9%84%20%D8%A7%D9%84%D9%85%D8%A4%D8%B4%D8%B1%3A%20%D9%86%D9%81%D8%B3%20%D8%A7%D9%84%D8%A3%D9%85%D8%B1%20%D9%8A%D8%B0%D9%87%D8%A8%20%D8%A5%D9%84%D9%89%20%D9%85%D8%B5%D8%A8%D8%A7%D8%AD%20%D9%8A%D8%AD%D8%AF%D8%AF%D9%87%20Index%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20SelectNotPoint%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20%D8%B1%D9%82%D9%85%20%D8%A7%D9%84%D9%87%D8%AF%D9%81%20%D8%A8%D8%A7%D9%84%D8%AB%D9%86%D8%A7%D8%A6%D9%8A%3A%200%20%D8%A5%D9%84%D9%89%203%20%2A%29%0A%20%20S4%20%20%20%20%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20%D8%A7%D9%84%D8%A3%D9%85%D8%B1%20%D9%86%D9%81%D8%B3%D9%87%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%2C%20L4%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Index%20%3A%20INT%3B%0AEND_VAR%0A%0A%28%2A%201.%20Index%20%D9%85%D9%86%20%D9%85%D9%81%D8%AA%D8%A7%D8%AD%D9%8A%D9%86%20%2A%29%0AIndex%20%3A%3D%200%3B%0AIF%20S1%20THEN%20Index%20%3A%3D%20Index%20%2B%201%3B%20END_IF%3B%0AIF%20S2%20THEN%20Index%20%3A%3D%20Index%20%2B%202%3B%20END_IF%3B%0A%0A%28%2A%202.%20%D8%A8%D8%AF%D9%84%20%D9%85%D8%A4%D8%B4%D8%B1%20%D8%A5%D9%84%D9%89%20%D9%85%D8%B5%D8%A8%D8%A7%D8%AD%3A%20CASE%20%D9%8A%D9%88%D8%AC%D9%91%D9%87%20%D8%A7%D9%84%D8%A3%D9%85%D8%B1%20%D9%84%D9%84%D9%87%D8%AF%D9%81%20%D8%A7%D9%84%D8%B5%D8%AD%D9%8A%D8%AD%20%D9%81%D9%82%D8%B7%20%2A%29%0AL1%20%3A%3D%20FALSE%3B%20L2%20%3A%3D%20FALSE%3B%20L3%20%3A%3D%20FALSE%3B%20L4%20%3A%3D%20FALSE%3B%0ACASE%20Index%20OF%0A%20%200%3A%20L1%20%3A%3D%20S4%3B%0A%20%201%3A%20L2%20%3A%3D%20S4%3B%0A%20%202%3A%20L3%20%3A%3D%20S4%3B%0A%20%203%3A%20L4%20%3A%3D%20S4%3B%0AEND_CASE%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/references-and-pointers)

Process: Trainer (switches and lamps)

## Try this

1. Run the program and turn S4 on: L1 lights because Index is 0.
2. Turn S1 on, then S2, and watch Index: the command moves to L2, then L4.
3. That is what a pointer with a computed address does, except CASE can never write outside the four lamps.

## Code

```iecst
(* ==============================================================
   Lesson 24 · References and pointers
   Idea: pick the target by a number instead of a pointer: one command goes to the lamp that Index selects
   ============================================================== *)
PROGRAM SelectNotPoint
VAR_INPUT
  S1, S2 : BOOL;     (* target number in binary: 0 to 3 *)
  S4     : BOOL;     (* the command itself *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR
VAR
  Index : INT;
END_VAR

(* 1. Index from two switches *)
Index := 0;
IF S1 THEN Index := Index + 1; END_IF;
IF S2 THEN Index := Index + 2; END_IF;

(* 2. Instead of a pointer to a lamp: CASE routes the command to the right target only *)
L1 := FALSE; L2 := FALSE; L3 := FALSE; L4 := FALSE;
CASE Index OF
  0: L1 := S4;
  1: L2 := S4;
  2: L3 := S4;
  3: L4 := S4;
END_CASE;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
