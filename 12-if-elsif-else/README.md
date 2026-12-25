# 12. IF, ELSIF and ELSE

A priority selector: the first true condition wins and the rest are skipped.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2012%20%C2%B7%20IF%2C%20ELSIF%20and%20ELSE%0A%20%20%20Idea%3A%20a%20priority%20selector%3A%20the%20first%20true%20condition%20wins%20and%20the%20rest%20are%20skipped%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Priority%0AVAR_INPUT%0A%20%20S1%2C%20S2%2C%20S3%2C%20S4%20%3A%20BOOL%3B%20%20%20%28%2A%20S4%20is%20the%20highest%20priority%2C%20S1%20the%20lowest%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%2C%20L4%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Level%20%3A%20INT%3B%20%20%20%28%2A%20number%20of%20the%20highest%20active%20request%20%2A%29%0AEND_VAR%0A%0A%28%2A%201.%20The%20first%20true%20condition%20from%20the%20top%20sets%20Level%20%2A%29%0AIF%20S4%20THEN%0A%20%20Level%20%3A%3D%204%3B%0AELSIF%20S3%20THEN%0A%20%20Level%20%3A%3D%203%3B%0AELSIF%20S2%20THEN%0A%20%20Level%20%3A%3D%202%3B%0AELSIF%20S1%20THEN%0A%20%20Level%20%3A%3D%201%3B%0AELSE%0A%20%20Level%20%3A%3D%200%3B%20%20%20%28%2A%20no%20request%20%2A%29%0AEND_IF%3B%0A%0A%28%2A%202.%20Exactly%20one%20lamp%20lights%3A%20the%20winner%20%2A%29%0AL1%20%3A%3D%20Level%20%3D%201%3B%0AL2%20%3A%3D%20Level%20%3D%202%3B%0AL3%20%3A%3D%20Level%20%3D%203%3B%0AL4%20%3A%3D%20Level%20%3D%204%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2012%20%C2%B7%20IF%20%D9%88%20ELSIF%20%D9%88%20ELSE%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D9%85%D8%AD%D8%AF%D9%90%D9%91%D8%AF%20%D8%A3%D9%88%D9%84%D9%88%D9%8A%D8%A9%3A%20%D8%A3%D9%88%D9%84%20%D8%B4%D8%B1%D8%B7%20%D8%B5%D8%AD%D9%8A%D8%AD%20%D9%8A%D9%81%D9%88%D8%B2%20%D9%88%D8%A7%D9%84%D8%A8%D8%A7%D9%82%D9%8A%20%D9%8A%D9%8F%D8%AA%D8%AC%D8%A7%D9%87%D9%84%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Priority%0AVAR_INPUT%0A%20%20S1%2C%20S2%2C%20S3%2C%20S4%20%3A%20BOOL%3B%20%20%20%28%2A%20S4%20%D8%A3%D8%B9%D9%84%D9%89%20%D8%A3%D9%88%D9%84%D9%88%D9%8A%D8%A9%20%D9%88%20S1%20%D8%A3%D8%AF%D9%86%D8%A7%D9%87%D8%A7%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%2C%20L4%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Level%20%3A%20INT%3B%20%20%20%28%2A%20%D8%B1%D9%82%D9%85%20%D8%A3%D8%B9%D9%84%D9%89%20%D8%B7%D9%84%D8%A8%20%D9%81%D8%B9%D9%91%D8%A7%D9%84%20%2A%29%0AEND_VAR%0A%0A%28%2A%201.%20%D8%A3%D9%88%D9%84%20%D8%B4%D8%B1%D8%B7%20%D8%B5%D8%AD%D9%8A%D8%AD%20%D9%85%D9%86%20%D8%A7%D9%84%D8%A3%D8%B9%D9%84%D9%89%20%D9%8A%D8%AD%D8%AF%D8%AF%20Level%20%2A%29%0AIF%20S4%20THEN%0A%20%20Level%20%3A%3D%204%3B%0AELSIF%20S3%20THEN%0A%20%20Level%20%3A%3D%203%3B%0AELSIF%20S2%20THEN%0A%20%20Level%20%3A%3D%202%3B%0AELSIF%20S1%20THEN%0A%20%20Level%20%3A%3D%201%3B%0AELSE%0A%20%20Level%20%3A%3D%200%3B%20%20%20%28%2A%20%D9%84%D8%A7%20%D8%B7%D9%84%D8%A8%20%2A%29%0AEND_IF%3B%0A%0A%28%2A%202.%20%D9%85%D8%B5%D8%A8%D8%A7%D8%AD%20%D9%88%D8%A7%D8%AD%D8%AF%20%D9%81%D9%82%D8%B7%20%D9%8A%D8%B6%D9%8A%D8%A1%3A%20%D8%B5%D8%A7%D8%AD%D8%A8%20%D8%A7%D9%84%D8%A3%D9%88%D9%84%D9%88%D9%8A%D8%A9%20%2A%29%0AL1%20%3A%3D%20Level%20%3D%201%3B%0AL2%20%3A%3D%20Level%20%3D%202%3B%0AL3%20%3A%3D%20Level%20%3D%203%3B%0AL4%20%3A%3D%20Level%20%3D%204%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/if-elsif-else)

Process: Trainer (switches and lamps)

## Try this

1. Run the program, turn on S1, then S3: only L3 lights because S3 has the higher priority.
2. Turn S4 on: the light moves to L4.
3. Reverse the order so it starts with S1 and download again: now S1 always wins.
4. Delete the ELSE branch: Level keeps its last value when every switch is off.

## Code

```iecst
(* ==============================================================
   Lesson 12 · IF, ELSIF and ELSE
   Idea: a priority selector: the first true condition wins and the rest are skipped
   ============================================================== *)
PROGRAM Priority
VAR_INPUT
  S1, S2, S3, S4 : BOOL;   (* S4 is the highest priority, S1 the lowest *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;
END_VAR
VAR
  Level : INT;   (* number of the highest active request *)
END_VAR

(* 1. The first true condition from the top sets Level *)
IF S4 THEN
  Level := 4;
ELSIF S3 THEN
  Level := 3;
ELSIF S2 THEN
  Level := 2;
ELSIF S1 THEN
  Level := 1;
ELSE
  Level := 0;   (* no request *)
END_IF;

(* 2. Exactly one lamp lights: the winner *)
L1 := Level = 1;
L2 := Level = 2;
L3 := Level = 3;
L4 := Level = 4;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
