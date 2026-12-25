# 15. The WHILE loop

WHILE repeats until its condition fails, so it needs a guard that guarantees it ends.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2015%20%C2%B7%20The%20WHILE%20loop%0A%20%20%20Idea%3A%20WHILE%20repeats%20until%20its%20condition%20fails%2C%20so%20it%20needs%20a%20guard%20that%20guarantees%20it%20ends%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20WhileBounded%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%3A%20BOOL%3B%0A%20%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Room%20%20%3A%20REAL%3B%0A%20%20Shots%20%3A%20INT%3B%20%20%20%20%28%2A%20how%20many%207.5%25%20doses%20still%20fit%20%2A%29%0A%20%20Guard%20%3A%20INT%3B%20%20%20%20%28%2A%20the%20guard%3A%20an%20upper%20limit%20on%20loops%20%2A%29%0AEND_VAR%0A%0A%28%2A%201.%20Start%20from%20the%20current%20level%20every%20scan%20%2A%29%0ARoom%20%3A%3D%20Level%3B%0AShots%20%3A%3D%200%3B%0AGuard%20%3A%3D%200%3B%0A%0A%28%2A%202.%20Add%20doses%20up%20to%2095%25%3B%20the%20guard%20stops%20an%20endless%20loop%20%2A%29%0AWHILE%20Room%20%2B%207.5%20%3C%3D%2095.0%20AND%20Guard%20%3C%2050%20DO%0A%20%20Room%20%3A%3D%20Room%20%2B%207.5%3B%0A%20%20Shots%20%3A%3D%20Shots%20%2B%201%3B%0A%20%20Guard%20%3A%3D%20Guard%20%2B%201%3B%0AEND_WHILE%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Shots%20%3E%200%3B%0ALamp%20%3A%3D%20Shots%20%3C%3D%202%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2015%20%C2%B7%20%D8%AD%D9%84%D9%82%D8%A9%20WHILE%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20WHILE%20%D8%AA%D9%83%D8%B1%D8%B1%20%D8%AD%D8%AA%D9%89%20%D9%8A%D8%AA%D8%AD%D9%82%D9%82%20%D8%A7%D9%84%D8%B4%D8%B1%D8%B7%D8%8C%20%D9%88%D9%84%D8%B0%D9%84%D9%83%20%D8%AA%D8%AD%D8%AA%D8%A7%D8%AC%20%D8%AD%D8%A7%D8%B1%D8%B3%D8%A7%D9%8B%20%D9%8A%D8%B6%D9%85%D9%86%20%D8%A3%D9%86%D9%87%D8%A7%20%D8%AA%D9%86%D8%AA%D9%87%D9%8A%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20WhileBounded%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%0A%20%20Stop%20%20%3A%20BOOL%3B%0A%20%20Level%20%3A%20REAL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%3A%20BOOL%3B%0A%20%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Room%20%20%3A%20REAL%3B%0A%20%20Shots%20%3A%20INT%3B%20%20%20%20%28%2A%20%D9%83%D9%85%20%D8%AC%D8%B1%D8%B9%D8%A9%207.5%25%20%D8%AA%D8%AA%D8%B3%D8%B9%20%D9%82%D8%A8%D9%84%20%D8%A7%D9%84%D8%A7%D9%85%D8%AA%D9%84%D8%A7%D8%A1%20%2A%29%0A%20%20Guard%20%3A%20INT%3B%20%20%20%20%28%2A%20%D8%A7%D9%84%D8%AD%D8%A7%D8%B1%D8%B3%3A%20%D8%AD%D8%AF%20%D8%A3%D9%82%D8%B5%D9%89%20%D9%84%D9%84%D8%AF%D9%88%D8%B1%D8%A7%D8%AA%20%2A%29%0AEND_VAR%0A%0A%28%2A%201.%20%D9%86%D8%A8%D8%AF%D8%A3%20%D9%85%D9%86%20%D8%A7%D9%84%D9%85%D8%B3%D8%AA%D9%88%D9%89%20%D8%A7%D9%84%D8%AD%D8%A7%D9%84%D9%8A%20%D9%81%D9%8A%20%D9%83%D9%84%20%D9%85%D8%B3%D8%AD%20%2A%29%0ARoom%20%3A%3D%20Level%3B%0AShots%20%3A%3D%200%3B%0AGuard%20%3A%3D%200%3B%0A%0A%28%2A%202.%20%D8%A3%D8%B6%D9%81%20%D8%AC%D8%B1%D8%B9%D8%A7%D8%AA%20%D8%AD%D8%AA%D9%89%2095%25%D8%8C%20%D9%88%D8%A7%D9%84%D8%AD%D8%A7%D8%B1%D8%B3%20%D9%8A%D9%85%D9%86%D8%B9%20%D8%A7%D9%84%D8%AD%D9%84%D9%82%D8%A9%20%D8%A7%D9%84%D9%84%D8%A7%D9%86%D9%87%D8%A7%D8%A6%D9%8A%D8%A9%20%2A%29%0AWHILE%20Room%20%2B%207.5%20%3C%3D%2095.0%20AND%20Guard%20%3C%2050%20DO%0A%20%20Room%20%3A%3D%20Room%20%2B%207.5%3B%0A%20%20Shots%20%3A%3D%20Shots%20%2B%201%3B%0A%20%20Guard%20%3A%3D%20Guard%20%2B%201%3B%0AEND_WHILE%3B%0A%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Shots%20%3E%200%3B%0ALamp%20%3A%3D%20Shots%20%3C%3D%202%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/while-repeat-exit-return)

Process: Tank

## Try this

1. Run the program and watch Shots: how many doses still fit in the tank.
2. Press START: as the level rises Shots comes down, and the lamp lights at two doses or fewer.
3. Change 7.5 to 0.0 in both lines: without the Guard the loop would never end; with it, it stops at 50.

## Code

```iecst
(* ==============================================================
   Lesson 15 · The WHILE loop
   Idea: WHILE repeats until its condition fails, so it needs a guard that guarantees it ends
   ============================================================== *)
PROGRAM WhileBounded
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
  Room  : REAL;
  Shots : INT;    (* how many 7.5% doses still fit *)
  Guard : INT;    (* the guard: an upper limit on loops *)
END_VAR

(* 1. Start from the current level every scan *)
Room := Level;
Shots := 0;
Guard := 0;

(* 2. Add doses up to 95%; the guard stops an endless loop *)
WHILE Room + 7.5 <= 95.0 AND Guard < 50 DO
  Room := Room + 7.5;
  Shots := Shots + 1;
  Guard := Guard + 1;
END_WHILE;

Pump := (Start OR Pump) AND NOT Stop AND Shots > 0;
Lamp := Shots <= 2;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
