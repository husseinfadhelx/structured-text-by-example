# Sequential start of four outputs

START turns on the first output, then one more every three seconds, so the loads do not all start together.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=PROGRAM%20SequentialStart%0AVAR_INPUT%0A%20%20PB1%2C%20PB2%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%20%20%28%2A%20start%2C%20stop%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%2C%20L4%20%3A%20BOOL%3B%20%20%20%20%20%20%28%2A%20the%20four%20breakers%20%2A%29%0AEND_VAR%0AVAR%0A%20%20Run%20%20%20%20%3A%20BOOL%3B%0A%20%20Step%20%20%20%3A%20INT%3B%0A%20%20StepT%20%20%3A%20TON%3B%0AEND_VAR%0A%0ARun%20%3A%3D%20%28PB1%20OR%20Run%29%20AND%20NOT%20PB2%3B%0A%0A%28%2A%20The%20timer%20is%20called%20every%20scan%20and%20restarts%20itself%20%2A%29%0AStepT%28IN%20%3A%3D%20Run%20AND%20NOT%20StepT.Q%2C%20PT%20%3A%3D%20T%233s%29%3B%0A%0AIF%20NOT%20Run%20THEN%0A%20%20Step%20%3A%3D%200%3B%0AELSIF%20StepT.Q%20AND%20Step%20%3C%203%20THEN%0A%20%20Step%20%3A%3D%20Step%20%2B%201%3B%0AEND_IF%3B%0A%0AL1%20%3A%3D%20Run%3B%0AL2%20%3A%3D%20Run%20AND%20Step%20%3E%3D%201%3B%0AL3%20%3A%3D%20Run%20AND%20Step%20%3E%3D%202%3B%0AL4%20%3A%3D%20Run%20AND%20Step%20%3E%3D%203%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=PROGRAM%20SequentialStart%0AVAR_INPUT%0A%20%20PB1%2C%20PB2%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%20%20%28%2A%20start%2C%20stop%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20L1%2C%20L2%2C%20L3%2C%20L4%20%3A%20BOOL%3B%20%20%20%20%20%20%28%2A%20the%20four%20breakers%20%2A%29%0AEND_VAR%0AVAR%0A%20%20Run%20%20%20%20%3A%20BOOL%3B%0A%20%20Step%20%20%20%3A%20INT%3B%0A%20%20StepT%20%20%3A%20TON%3B%0AEND_VAR%0A%0ARun%20%3A%3D%20%28PB1%20OR%20Run%29%20AND%20NOT%20PB2%3B%0A%0A%28%2A%20The%20timer%20is%20called%20every%20scan%20and%20restarts%20itself%20%2A%29%0AStepT%28IN%20%3A%3D%20Run%20AND%20NOT%20StepT.Q%2C%20PT%20%3A%3D%20T%233s%29%3B%0A%0AIF%20NOT%20Run%20THEN%0A%20%20Step%20%3A%3D%200%3B%0AELSIF%20StepT.Q%20AND%20Step%20%3C%203%20THEN%0A%20%20Step%20%3A%3D%20Step%20%2B%201%3B%0AEND_IF%3B%0A%0AL1%20%3A%3D%20Run%3B%0AL2%20%3A%3D%20Run%20AND%20Step%20%3E%3D%201%3B%0AL3%20%3A%3D%20Run%20AND%20Step%20%3E%3D%202%3B%0AL4%20%3A%3D%20Run%20AND%20Step%20%3E%3D%203%3B%0A%0AEND_PROGRAM)

Process: Trainer (switches and lamps)

## What went wrong in the first version

The timer is called only while `START` is on. With a push button, the first output turns on and the sequence stops there when you let go. The program also writes to `START`, which is an input, so on real wiring the next input update overwrites that.

## What changed

A latched `Run` replaces the held button, the timer is called on every scan, and the step stops counting at 3.

## Try this

1. Press PB1 once: L1 comes on, then L2, L3 and L4, three seconds apart.
2. Press PB2 in the middle of the sequence, then PB1 again: it starts from L1.
3. Make the stop sequential too: L4 off first, L1 last.

## Code

```iecst
PROGRAM SequentialStart
VAR_INPUT
  PB1, PB2 : BOOL;            (* start, stop *)
END_VAR
VAR_OUTPUT
  L1, L2, L3, L4 : BOOL;      (* the four breakers *)
END_VAR
VAR
  Run    : BOOL;
  Step   : INT;
  StepT  : TON;
END_VAR

Run := (PB1 OR Run) AND NOT PB2;

(* The timer is called every scan and restarts itself *)
StepT(IN := Run AND NOT StepT.Q, PT := T#3s);

IF NOT Run THEN
  Step := 0;
ELSIF StepT.Q AND Step < 3 THEN
  Step := Step + 1;
END_IF;

L1 := Run;
L2 := Run AND Step >= 1;
L3 := Run AND Step >= 2;
L4 := Run AND Step >= 3;

END_PROGRAM
```

The first version, as written in CODESYS: [original.st](original.st)

## بالعربي

<div dir="rtl">

**تشغيل متسلسل لأربعة مخارج.** المؤقت يُستدعى فقط أثناء الضغط على START. إذا كان زراً نابضاً يعمل المخرج الأول ويتوقف التسلسل عند رفع اليد. الحل: ذاكرة تشغيل Run، واستدعاء المؤقت في كل دورة مسح.

</div>
