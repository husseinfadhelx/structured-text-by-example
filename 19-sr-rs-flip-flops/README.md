# 19. SR and RS

Up through an SR block, down through an RS block: when both commands arrive you know which one wins.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%2019%20%C2%B7%20SR%20and%20RS%0A%20%20%20Idea%3A%20up%20through%20an%20SR%20block%2C%20down%20through%20an%20RS%20block%3A%20when%20both%20commands%20arrive%20you%20know%20which%20one%20wins%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Latches%0AVAR_INPUT%0A%20%20BtnOpen%2C%20BtnClose%20%3A%20BOOL%3B%0A%20%20LsOpen%2C%20LsClosed%20%20%3A%20BOOL%3B%0A%20%20Beam%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20MotUp%2C%20MotDown%2C%20Beacon%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Up%20%20%20%3A%20SR%3B%20%20%20%28%2A%20SET%20wins%3A%20an%20open%20command%20is%20enough%20%2A%29%0A%20%20Down%20%3A%20RS%3B%20%20%20%28%2A%20RESET%20wins%3A%20safety%20beats%20closing%20%2A%29%0AEND_VAR%0A%0A%28%2A%201.%20Opening%20wins%20even%20with%20CLOSE%20pressed%20too%20%2A%29%0AUp%28S1%20%3A%3D%20BtnOpen%2C%20R%20%3A%3D%20LsOpen%20OR%20BtnClose%29%3B%0A%0A%28%2A%202.%20Closing%20always%20stops%20at%20the%20beam%2C%20the%20limit%20or%20OPEN%20%2A%29%0ADown%28S%20%3A%3D%20BtnClose%2C%20R1%20%3A%3D%20LsClosed%20OR%20Beam%20OR%20BtnOpen%29%3B%0A%0A%28%2A%203.%20Interlock%20on%20the%20outputs%20%2A%29%0AMotUp%20%3A%3D%20Up.Q1%3B%0AMotDown%20%3A%3D%20Down.Q1%20AND%20NOT%20Up.Q1%3B%0ABeacon%20%3A%3D%20MotUp%20OR%20MotDown%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%2019%20%C2%B7%20SR%20%D9%88%20RS%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%A7%D9%84%D8%B5%D8%B9%D9%88%D8%AF%20%D8%A8%D9%83%D8%AA%D9%84%D8%A9%20SR%20%D9%88%D8%A7%D9%84%D9%86%D8%B2%D9%88%D9%84%20%D8%A8%D9%83%D8%AA%D9%84%D8%A9%20RS%3A%20%D8%B9%D9%86%D8%AF%D9%85%D8%A7%20%D9%8A%D8%A3%D8%AA%D9%8A%20%D8%A7%D9%84%D8%A3%D9%85%D8%B1%D8%A7%D9%86%20%D9%85%D8%B9%D8%A7%D9%8B%20%D8%AA%D8%B9%D8%B1%D9%81%20%D8%A3%D9%8A%D9%87%D9%85%D8%A7%20%D9%8A%D9%81%D9%88%D8%B2%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20Latches%0AVAR_INPUT%0A%20%20BtnOpen%2C%20BtnClose%20%3A%20BOOL%3B%0A%20%20LsOpen%2C%20LsClosed%20%20%3A%20BOOL%3B%0A%20%20Beam%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20MotUp%2C%20MotDown%2C%20Beacon%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Up%20%20%20%3A%20SR%3B%20%20%20%28%2A%20SET%20%D9%8A%D9%81%D9%88%D8%B2%3A%20%D9%8A%D9%83%D9%81%D9%8A%20%D8%A3%D9%85%D8%B1%20%D8%A7%D9%84%D9%81%D8%AA%D8%AD%20%2A%29%0A%20%20Down%20%3A%20RS%3B%20%20%20%28%2A%20RESET%20%D9%8A%D9%81%D9%88%D8%B2%3A%20%D8%A7%D9%84%D8%A3%D9%85%D8%A7%D9%86%20%D8%A3%D9%87%D9%85%20%D9%85%D9%86%20%D8%A7%D9%84%D8%A5%D8%BA%D9%84%D8%A7%D9%82%20%2A%29%0AEND_VAR%0A%0A%28%2A%201.%20%D8%A7%D9%84%D9%81%D8%AA%D8%AD%20%D9%8A%D9%86%D8%AC%D8%AD%20%D8%AD%D8%AA%D9%89%20%D9%84%D9%88%20%D8%B6%D9%8F%D8%BA%D8%B7%20CLOSE%20%D9%85%D8%B9%D9%87%20%2A%29%0AUp%28S1%20%3A%3D%20BtnOpen%2C%20R%20%3A%3D%20LsOpen%20OR%20BtnClose%29%3B%0A%0A%28%2A%202.%20%D8%A7%D9%84%D8%A5%D8%BA%D9%84%D8%A7%D9%82%20%D9%8A%D8%AA%D9%88%D9%82%D9%81%20%D8%AF%D8%A7%D8%A6%D9%85%D8%A7%D9%8B%20%D8%B9%D9%86%D8%AF%20%D8%A7%D9%84%D8%B4%D8%B9%D8%A7%D8%B9%20%D8%A3%D9%88%20%D8%A7%D9%84%D9%88%D8%B5%D9%88%D9%84%20%D8%A3%D9%88%20OPEN%20%2A%29%0ADown%28S%20%3A%3D%20BtnClose%2C%20R1%20%3A%3D%20LsClosed%20OR%20Beam%20OR%20BtnOpen%29%3B%0A%0A%28%2A%203.%20%D8%AD%D9%85%D8%A7%D9%8A%D8%A9%20%D9%85%D8%AA%D8%A8%D8%A7%D8%AF%D9%84%D8%A9%20%D8%B9%D9%84%D9%89%20%D8%A7%D9%84%D9%85%D8%AE%D8%A7%D8%B1%D8%AC%20%2A%29%0AMotUp%20%3A%3D%20Up.Q1%3B%0AMotDown%20%3A%3D%20Down.Q1%20AND%20NOT%20Up.Q1%3B%0ABeacon%20%3A%3D%20MotUp%20OR%20MotDown%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/sr-rs-flip-flops)

Process: Roller door

## Try this

1. Run the program and tap OPEN: the door rises and stops at the limit switch.
2. Press CLOSE: it comes down. Turn on "car in doorway" while it moves: it stops at once, because RESET wins in an RS.
3. Watch Up.Q1 and Down.Q1 in the watch table.
4. Change Down to SR (inputs S1 and R) and download again: now a held CLOSE beats the beam, which is dangerous.

## Code

```iecst
(* ==============================================================
   Lesson 19 · SR and RS
   Idea: up through an SR block, down through an RS block: when both commands arrive you know which one wins
   ============================================================== *)
PROGRAM Latches
VAR_INPUT
  BtnOpen, BtnClose : BOOL;
  LsOpen, LsClosed  : BOOL;
  Beam : BOOL;
END_VAR
VAR_OUTPUT
  MotUp, MotDown, Beacon : BOOL;
END_VAR
VAR
  Up   : SR;   (* SET wins: an open command is enough *)
  Down : RS;   (* RESET wins: safety beats closing *)
END_VAR

(* 1. Opening wins even with CLOSE pressed too *)
Up(S1 := BtnOpen, R := LsOpen OR BtnClose);

(* 2. Closing always stops at the beam, the limit or OPEN *)
Down(S := BtnClose, R1 := LsClosed OR Beam OR BtnOpen);

(* 3. Interlock on the outputs *)
MotUp := Up.Q1;
MotDown := Down.Q1 AND NOT Up.Q1;
Beacon := MotUp OR MotDown;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
