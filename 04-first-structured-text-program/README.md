# 04. Your first program

Seal-in: a short press starts the pump and it keeps running until STOP.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20Lesson%204%20%C2%B7%20Your%20first%20program%0A%20%20%20Idea%3A%20seal-in%3A%20a%20short%20press%20starts%20the%20pump%20and%20it%20keeps%20running%20until%20STOP%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20SealIn%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%20%20%20%28%2A%20start%20button%2C%20NO%20%2A%29%0A%20%20Stop%20%20%3A%20BOOL%3B%20%20%20%28%2A%20stop%20button%20%2A%29%0A%20%20Level%20%3A%20REAL%3B%20%20%20%28%2A%20tank%20level%20%25%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%3A%20BOOL%3B%0A%20%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%201.%20Seal-in%3A%20Pump%20keeps%20itself%20on%20after%20the%20button%20is%20released%20%2A%29%0A%28%2A%202.%20STOP%20and%20the%2095%25%20limit%20break%20the%20circuit%20%2A%29%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Level%20%3C%2095.0%3B%0A%0A%28%2A%203.%20A%20lamp%20that%20shows%20the%20pump%20is%20running%20%2A%29%0ALamp%20%3A%3D%20Pump%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=%28%2A%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%0A%20%20%20%D8%A7%D9%84%D8%AF%D8%B1%D8%B3%204%20%C2%B7%20%D8%A3%D9%88%D9%84%20%D8%A8%D8%B1%D9%86%D8%A7%D9%85%D8%AC%0A%20%20%20%D8%A7%D9%84%D9%81%D9%83%D8%B1%D8%A9%3A%20%D8%AA%D8%B4%D8%BA%D9%8A%D9%84%20%D8%B0%D8%A7%D8%AA%D9%8A%20%D8%A7%D9%84%D8%A5%D9%85%D8%B3%D8%A7%D9%83%3A%20%D8%B6%D8%BA%D8%B7%D8%A9%20%D9%82%D8%B5%D9%8A%D8%B1%D8%A9%20%D8%AA%D8%B4%D8%BA%D9%91%D9%84%20%D8%A7%D9%84%D9%85%D8%B6%D8%AE%D8%A9%20%D9%88%D8%AA%D8%A8%D9%82%D9%89%20%D8%AA%D8%B9%D9%85%D9%84%20%D8%AD%D8%AA%D9%89%20STOP%0A%20%20%20%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%3D%20%2A%29%0APROGRAM%20SealIn%0AVAR_INPUT%0A%20%20Start%20%3A%20BOOL%3B%20%20%20%28%2A%20%D8%B2%D8%B1%20%D8%AA%D8%B4%D8%BA%D9%8A%D9%84%20NO%20%2A%29%0A%20%20Stop%20%20%3A%20BOOL%3B%20%20%20%28%2A%20%D8%B2%D8%B1%20%D8%A5%D9%8A%D9%82%D8%A7%D9%81%20%2A%29%0A%20%20Level%20%3A%20REAL%3B%20%20%20%28%2A%20%D9%85%D8%B3%D8%AA%D9%88%D9%89%20%D8%A7%D9%84%D8%AE%D8%B2%D8%A7%D9%86%20%25%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Pump%20%3A%20BOOL%3B%0A%20%20Lamp%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%201.%20%D8%A7%D9%84%D8%A5%D9%85%D8%B3%D8%A7%D9%83%20%D8%A7%D9%84%D8%B0%D8%A7%D8%AA%D9%8A%3A%20Pump%20%D9%8A%D9%8F%D8%A8%D9%82%D9%8A%20%D9%86%D9%81%D8%B3%D9%87%20%D8%B4%D8%BA%D8%A7%D9%84%D8%A7%D9%8B%20%D8%A8%D8%B9%D8%AF%20%D8%AA%D8%B1%D9%83%20%D8%A7%D9%84%D8%B2%D8%B1%20%2A%29%0A%28%2A%202.%20STOP%20%D9%88%D8%A7%D9%84%D8%AD%D8%AF%20%D8%A7%D9%84%D8%A3%D8%B9%D9%84%D9%89%2095%25%20%D9%8A%D9%82%D8%B7%D8%B9%D8%A7%D9%86%20%D8%A7%D9%84%D8%AF%D8%A7%D8%A6%D8%B1%D8%A9%20%2A%29%0APump%20%3A%3D%20%28Start%20OR%20Pump%29%20AND%20NOT%20Stop%20AND%20Level%20%3C%2095.0%3B%0A%0A%28%2A%203.%20%D9%85%D8%B5%D8%A8%D8%A7%D8%AD%20%D9%8A%D8%A8%D9%8A%D9%91%D9%86%20%D8%A3%D9%86%20%D8%A7%D9%84%D9%85%D8%B6%D8%AE%D8%A9%20%D8%AA%D8%B9%D9%85%D9%84%20%2A%29%0ALamp%20%3A%3D%20Pump%3B%0A%0AEND_PROGRAM) · [Read the lesson](https://husseinfadhel.com/en/learn/structured-text/first-structured-text-program)

Process: Tank

## Try this

1. Press START for a moment and let go: the pump keeps running.
2. Press STOP: it stops at once.
3. Start it again and let the level pass 95%: it stops by itself.
4. In the ladder diagram notice the Pump contact in parallel with Start: that is the seal-in.

## Code

```iecst
(* ==============================================================
   Lesson 4 · Your first program
   Idea: seal-in: a short press starts the pump and it keeps running until STOP
   ============================================================== *)
PROGRAM SealIn
VAR_INPUT
  Start : BOOL;   (* start button, NO *)
  Stop  : BOOL;   (* stop button *)
  Level : REAL;   (* tank level % *)
END_VAR
VAR_OUTPUT
  Pump : BOOL;
  Lamp : BOOL;
END_VAR

(* 1. Seal-in: Pump keeps itself on after the button is released *)
(* 2. STOP and the 95% limit break the circuit *)
Pump := (Start OR Pump) AND NOT Stop AND Level < 95.0;

(* 3. A lamp that shows the pump is running *)
Lamp := Pump;

END_PROGRAM
```

The same program with Arabic comments: [program.ar.st](program.ar.st)
