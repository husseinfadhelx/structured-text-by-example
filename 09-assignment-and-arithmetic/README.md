# 09. Assignment and arithmetic

:= writes the value, multiplication comes before addition, and INT division drops the fraction.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%209%20%C2%B7%20Assignment%20and%20arithmetic%0A%20%20%20Idea%3A%20%3A%3D%20writes%20the%20value%2C%20multiplication%20comes%20before%20addition%2C%20and%20INT%20division%20drops%20the%20fraction%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Arithmetic%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%3A%20BOOL%3B%0A%20%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Litres%20%20%20%3A%20REAL%3B%0A%20%20Last%20%20%20%20%20%3A%20REAL%3B%0A%20%20Rate%20%20%20%20%20%3A%20REAL%3B%20%20%20%20%20%20%20%20%28%2A%20litres%20per%20minute%20%2A%29%0A%20%20IntHalf%20%20%3A%20INT%3B%0A%20%20RealHalf%20%3A%20REAL%3B%0A%20%20NoParens%20%3A%20REAL%3B%0A%20%20Parens%20%20%20%3A%20REAL%3B%0AEND_VAR%0A%0A%28%2A%201.%20The%20tank%20holds%202500%20litres%20%2A%29%0ALitres%20%3A%3D%20Level%20%2F%20100.0%20%2A%202500.0%3B%0A%0A%28%2A%202.%20Fill%20rate%3A%20the%20change%20between%20two%20scans%20times%201200%20scans%20a%20minute%20%2A%29%0ARate%20%3A%3D%20%28Litres%20-%20Last%29%20%2A%201200.0%3B%0ALast%20%3A%3D%20Litres%3B%0A%0A%28%2A%203.%20Division%3A%20INT%20drops%20the%20fraction%2C%20REAL%20keeps%20it%20%2A%29%0AIntHalf%20%3A%3D%207%20%2F%202%3B%0ARealHalf%20%3A%3D%207.0%20%2F%202.0%3B%0A%0A%28%2A%204.%20Precedence%3A%20multiplication%20first%20unless%20you%20use%20brackets%20%2A%29%0ANoParens%20%3A%3D%202.0%20%2B%203.0%20%2A%204.0%3B%0AParens%20%3A%3D%20%282.0%20%2B%203.0%29%20%2A%204.0%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Litres%20%3C%202200.0%3B%0ALamp%20%3A%3D%20Rate%20%3E%20100.0%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%209%20%C2%B7%20%D8%A7%D9%84%D8%A5%D8%B3%D9%86%D8%A7%D8%AF%20%D9%88%D8%A7%D9%84%D8%AD%D8%B3%D8%A7%D8%A8%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%3A%3D%20%D9%8A%D9%83%D8%AA%D8%A8%20%D8%A7%D9%84%D9%82%D9%8A%D9%85%D8%A9%D8%8C%20%D9%88%D8%A7%D9%84%D8%B6%D8%B1%D8%A8%20%D9%82%D8%A8%D9%84%20%D8%A7%D9%84%D8%AC%D9%85%D8%B9%D8%8C%20%D9%88%D9%82%D8%B3%D9%85%D8%A9%20INT%20%D8%AA%D9%81%D9%82%D8%AF%20%D8%A7%D9%84%D9%83%D8%B3%D8%B1%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Arithmetic%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%3A%20BOOL%3B%0A%20%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Litres%20%20%20%3A%20REAL%3B%0A%20%20Last%20%20%20%20%20%3A%20REAL%3B%0A%20%20Rate%20%20%20%20%20%3A%20REAL%3B%20%20%20%20%20%20%20%20%28%2A%20%D9%84%D8%AA%D8%B1%20%D9%81%D9%8A%20%D8%A7%D9%84%D8%AF%D9%82%D9%8A%D9%82%D8%A9%20%2A%29%0A%20%20IntHalf%20%20%3A%20INT%3B%0A%20%20RealHalf%20%3A%20REAL%3B%0A%20%20NoParens%20%3A%20REAL%3B%0A%20%20Parens%20%20%20%3A%20REAL%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%AD%D8%AC%D9%85%20%D8%A7%D9%84%D8%AE%D8%B2%D8%A7%D9%86%202500%20%D9%84%D8%AA%D8%B1%20%2A%29%0ALitres%20%3A%3D%20Level%20%2F%20100.0%20%2A%202500.0%3B%0A%0A%28%2A%202.%20%D9%85%D8%B9%D8%AF%D9%84%20%D8%A7%D9%84%D8%AA%D8%B9%D8%A8%D8%A6%D8%A9%3A%20%D8%A7%D9%84%D9%81%D8%B1%D9%82%20%D8%A8%D9%8A%D9%86%20%D9%85%D8%B3%D8%AD%D9%8A%D9%86%20%D8%B6%D8%B1%D8%A8%201200%20%D9%85%D8%B3%D8%AD%20%D9%81%D9%8A%20%D8%A7%D9%84%D8%AF%D9%82%D9%8A%D9%82%D8%A9%20%2A%29%0ARate%20%3A%3D%20%28Litres%20-%20Last%29%20%2A%201200.0%3B%0ALast%20%3A%3D%20Litres%3B%0A%0A%28%2A%203.%20%D8%A7%D9%84%D9%82%D8%B3%D9%85%D8%A9%3A%20INT%20%D9%8A%D9%82%D8%B7%D8%B9%20%D8%A7%D9%84%D9%83%D8%B3%D8%B1%20%D9%88%20REAL%20%D9%8A%D8%AD%D9%81%D8%B8%D9%87%20%2A%29%0AIntHalf%20%3A%3D%207%20%2F%202%3B%0ARealHalf%20%3A%3D%207.0%20%2F%202.0%3B%0A%0A%28%2A%204.%20%D8%A7%D9%84%D8%A3%D9%88%D9%84%D9%88%D9%8A%D8%A9%3A%20%D8%A7%D9%84%D8%B6%D8%B1%D8%A8%20%D8%A3%D9%88%D9%84%D8%A7%D9%8B%20%D8%A5%D9%84%D8%A7%20%D8%A8%D8%A7%D9%84%D8%A3%D9%82%D9%88%D8%A7%D8%B3%20%2A%29%0ANoParens%20%3A%3D%202.0%20%2B%203.0%20%2A%204.0%3B%0AParens%20%3A%3D%20%282.0%20%2B%203.0%29%20%2A%204.0%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Litres%20%3C%202200.0%3B%0ALamp%20%3A%3D%20Rate%20%3E%20100.0%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/assignment-and-arithmetic)

Process: Tank

## Try this

1. Run the program and compare IntHalf (3) with RealHalf (3.5) in the watch table.
2. Compare NoParens (14) with Parens (20): the brackets changed the result.
3. Press START and watch Rate: the lamp lights while the fill rate is above 100 litres a minute.

## Code

```iecst
(* ==============================================================
   Lesson 9 · Assignment and arithmetic
   Idea: := writes the value, multiplication comes before addition, and INT division drops the fraction
   ============================================================== *)
PROGRAM Arithmetic
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump : BOOL;
  Lamp : BOOL;
END_VAR
VAR
  Litres   : REAL;
  Last     : REAL;
  Rate     : REAL;        (* litres per minute *)
  IntHalf  : INT;
  RealHalf : REAL;
  NoParens : REAL;
  Parens   : REAL;
END_VAR

(* 1. The tank holds 2500 litres *)
Litres := Level / 100.0 * 2500.0;

(* 2. Fill rate: the change between two scans times 1200 scans a minute *)
Rate := (Litres - Last) * 1200.0;
Last := Litres;

(* 3. Division: INT drops the fraction, REAL keeps it *)
IntHalf := 7 / 2;
RealHalf := 7.0 / 2.0;

(* 4. Precedence: multiplication first unless you use brackets *)
NoParens := 2.0 + 3.0 * 4.0;
Parens := (2.0 + 3.0) * 4.0;

Pump := (Start OR Pump) AND NOT Stop AND Litres < 2200.0;
Lamp := Rate > 100.0;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
