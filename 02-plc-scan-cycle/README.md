# 02. The scan cycle

The program runs top to bottom every scan, and the last line to write an output wins.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%202%20%C2%B7%20The%20scan%20cycle%0A%20%20%20Idea%3A%20the%20program%20runs%20top%20to%20bottom%20every%20scan%2C%20and%20the%20last%20line%20to%20write%20an%20output%20wins%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20ScanDemo%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Scans%20%3A%20DINT%3B%20%20%20%20%28%2A%20goes%20up%20by%20one%20every%20scan%20%2A%29%0A%20%20Phase%20%3A%20INT%3B%0AEND_VAR%0A%0A%28%2A%201.%20Scan%20counter%3A%20how%20many%20times%20the%20program%20ran%20%2A%29%0AScans%20%3A%3D%20Scans%20%2B%201%3B%0A%0A%28%2A%202.%20Two%20lines%20write%20L1%3A%20the%20second%20always%20wins%20%2A%29%0AL1%20%3A%3D%20S1%3B%0AL1%20%3A%3D%20S2%3B%0A%0A%28%2A%203.%20A%20blink%20counted%20in%20scans%3A%2010%20scans%20on%2C%2010%20off%20%2A%29%0APhase%20%3A%3D%20Scans%20MOD%2020%3B%0AL2%20%3A%3D%20Phase%20%3C%2010%3B%0A%0A%28%2A%204.%20L3%20reads%20L1%20after%20it%20was%20written%20in%20this%20same%20scan%20%2A%29%0AL3%20%3A%3D%20L1%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%202%20%C2%B7%20%D8%AF%D9%88%D8%B1%D8%A9%20%D8%A7%D9%84%D9%85%D8%B3%D8%AD%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%A7%D9%84%D8%A8%D8%B1%D9%86%D8%A7%D9%85%D8%AC%20%D9%8A%D9%86%D9%81%D9%8E%D9%91%D8%B0%20%D9%85%D9%86%20%D8%A7%D9%84%D8%A3%D8%B9%D9%84%D9%89%20%D9%84%D9%84%D8%A3%D8%B3%D9%81%D9%84%20%D9%81%D9%8A%20%D9%83%D9%84%20%D9%85%D8%B3%D8%AD%D8%8C%20%D9%88%D8%A2%D8%AE%D8%B1%20%D9%85%D9%86%20%D9%8A%D9%83%D8%AA%D8%A8%20%D8%A7%D9%84%D9%85%D8%AE%D8%B1%D8%AC%20%D9%87%D9%88%20%D8%A7%D9%84%D8%B0%D9%8A%20%D9%8A%D9%81%D9%88%D8%B2%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20ScanDemo%0AVAR_INPUT%0A%20%20S1%2C%20S2%20%3A%20BOOL%3B%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Scans%20%3A%20DINT%3B%20%20%20%20%28%2A%20%D9%8A%D8%B2%D9%8A%D8%AF%20%D9%88%D8%A7%D8%AD%D8%AF%D8%A7%D9%8B%20%D9%81%D9%8A%20%D9%83%D9%84%20%D9%85%D8%B3%D8%AD%20%2A%29%0A%20%20Phase%20%3A%20INT%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%B9%D8%AF%D9%91%D8%A7%D8%AF%20%D8%A7%D9%84%D9%85%D8%B3%D8%AD%3A%20%D9%83%D9%85%20%D9%85%D8%B1%D8%A9%20%D9%86%D9%8F%D9%81%D9%91%D8%B0%20%D8%A7%D9%84%D8%A8%D8%B1%D9%86%D8%A7%D9%85%D8%AC%20%2A%29%0AScans%20%3A%3D%20Scans%20%2B%201%3B%0A%0A%28%2A%202.%20%D8%B3%D8%B7%D8%B1%D8%A7%D9%86%20%D9%8A%D9%83%D8%AA%D8%A8%D8%A7%D9%86%20L1%3A%20%D8%A7%D9%84%D8%AB%D8%A7%D9%86%D9%8A%20%D9%8A%D9%81%D9%88%D8%B2%20%D8%AF%D8%A7%D8%A6%D9%85%D8%A7%D9%8B%20%2A%29%0AL1%20%3A%3D%20S1%3B%0AL1%20%3A%3D%20S2%3B%0A%0A%28%2A%203.%20%D9%88%D9%85%D9%8A%D8%B6%20%D9%85%D8%AD%D8%B3%D9%88%D8%A8%20%D8%A8%D8%A7%D9%84%D9%85%D8%B3%D8%AD%D8%A7%D8%AA%3A%2010%20%D9%85%D8%B3%D8%AD%D8%A7%D8%AA%20%D8%AA%D8%B4%D8%BA%D9%8A%D9%84%20%D9%8810%20%D8%A5%D8%B7%D9%81%D8%A7%D8%A1%20%2A%29%0APhase%20%3A%3D%20Scans%20MOD%2020%3B%0AL2%20%3A%3D%20Phase%20%3C%2010%3B%0A%0A%28%2A%204.%20L3%20%D9%8A%D9%82%D8%B1%D8%A3%20L1%20%D8%A8%D8%B9%D8%AF%20%D9%83%D8%AA%D8%A7%D8%A8%D8%AA%D9%87%20%D9%81%D9%8A%20%D9%86%D9%81%D8%B3%20%D8%A7%D9%84%D9%85%D8%B3%D8%AD%20%2A%29%0AL3%20%3A%3D%20L1%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/plc-scan-cycle)

Process: Trainer (switches and lamps)

## Try this

1. Run the program and watch Scans in the watch table and the SCAN counter at the top.
2. Turn S1 on by itself: L1 stays dark, because the line L1 := S2 comes after it and overwrites it.
3. Stop the program and press "One scan" again and again: Scans goes up by one each time and L2 changes every 10 presses.

## Code

```iecst
(* ==============================================================
   Lesson 2 · The scan cycle
   Idea: the program runs top to bottom every scan, and the last line to write an output wins
   ============================================================== *)
PROGRAM ScanDemo
VAR_INPUT
  S1, S2 : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Scans : DINT;    (* goes up by one every scan *)
  Phase : INT;
END_VAR

(* 1. Scan counter: how many times the program ran *)
Scans := Scans + 1;

(* 2. Two lines write L1: the second always wins *)
L1 := S1;
L1 := S2;

(* 3. A blink counted in scans: 10 scans on, 10 off *)
Phase := Scans MOD 20;
L2 := Phase < 10;

(* 4. L3 reads L1 after it was written in this same scan *)
L3 := L1;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
