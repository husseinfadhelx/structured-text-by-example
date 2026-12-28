# Stop, fill and go

A motor brings a container to a sensor and stops, a valve fills it to a level, then the motor takes it away.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=PROGRAM%20StopFillGo%0AVAR_INPUT%0A%20%20Enable%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20run%20switch%20%2A%29%0A%20%20Prox%20%20%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20container%20under%20the%20valve%20%2A%29%0A%20%20Full%20%20%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20level%20reached%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Motor%20%20%20%20%20%3A%20BOOL%3B%0A%20%20FillValve%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Done%20%3A%20BOOL%3B%20%20%20%20%20%20%20%28%2A%20this%20container%20is%20filled%20%2A%29%0AEND_VAR%0A%0A%28%2A%20Remember%20the%20filled%20container%20until%20it%20leaves%20the%20sensor%20%2A%29%0ADone%20%3A%3D%20%28Full%20OR%20Done%29%20AND%20Prox%3B%0A%0A%28%2A%20One%20line%20per%20output%2C%20so%20the%20two%20can%20never%20be%20on%20together%20%2A%29%0AMotor%20%20%20%20%20%3A%3D%20Enable%20AND%20%28NOT%20Prox%20OR%20Done%29%3B%0AFillValve%20%3A%3D%20Enable%20AND%20Prox%20AND%20NOT%20Done%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=PROGRAM%20StopFillGo%0AVAR_INPUT%0A%20%20Enable%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20run%20switch%20%2A%29%0A%20%20Prox%20%20%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20container%20under%20the%20valve%20%2A%29%0A%20%20Full%20%20%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20level%20reached%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20Motor%20%20%20%20%20%3A%20BOOL%3B%0A%20%20FillValve%20%3A%20BOOL%3B%0AEND_VAR%0AVAR%0A%20%20Done%20%3A%20BOOL%3B%20%20%20%20%20%20%20%28%2A%20this%20container%20is%20filled%20%2A%29%0AEND_VAR%0A%0A%28%2A%20Remember%20the%20filled%20container%20until%20it%20leaves%20the%20sensor%20%2A%29%0ADone%20%3A%3D%20%28Full%20OR%20Done%29%20AND%20Prox%3B%0A%0A%28%2A%20One%20line%20per%20output%2C%20so%20the%20two%20can%20never%20be%20on%20together%20%2A%29%0AMotor%20%20%20%20%20%3A%3D%20Enable%20AND%20%28NOT%20Prox%20OR%20Done%29%3B%0AFillValve%20%3A%3D%20Enable%20AND%20Prox%20AND%20NOT%20Done%3B%0A%0AEND_PROGRAM)

No matching process: watch and force the variables in the watch table.

## What went wrong in the first version

Turning `START` off does not stop the motor, because nothing sets `MOT` to 0 in that case. If the container is lost during filling, `PROX` goes off and the valve stays open.

## What changed

Each output has one line that states every condition it needs. When a condition goes away, the output goes off by itself.

## Try this

1. In the watch table force `Enable` on: the motor runs. Force `Prox` on: the motor stops and the valve opens.
2. Force `Full` on: the valve closes and the motor runs again. Then turn `Prox` and `Full` off.
3. Force `Prox` off during filling and check that the valve closes.

## Code

```iecst
PROGRAM StopFillGo
VAR_INPUT
  Enable : BOOL;     (* run switch *)
  Prox   : BOOL;     (* container under the valve *)
  Full   : BOOL;     (* level reached *)
END_VAR
VAR_OUTPUT
  Motor     : BOOL;
  FillValve : BOOL;
END_VAR
VAR
  Done : BOOL;       (* this container is filled *)
END_VAR

(* Remember the filled container until it leaves the sensor *)
Done := (Full OR Done) AND Prox;

(* One line per output, so the two can never be on together *)
Motor     := Enable AND (NOT Prox OR Done);
FillValve := Enable AND Prox AND NOT Done;

END_PROGRAM
```

The first version, as written in CODESYS: [original.st](original.st)

## بالعربي

<div dir="rtl">

**توقف وتعبئة ثم حركة.** إطفاء START لا يوقف المحرك، وإذا اختفت العبوة أثناء التعبئة يبقى الصمام مفتوحاً. الحل: سطر واحد لكل مخرج يجمع كل شروطه.

</div>
