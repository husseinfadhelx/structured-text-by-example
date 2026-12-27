# Up and down with end limits

Two buttons move a door or hoist, and an end limit stops it at each end.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=PROGRAM%20UpDownLimits%0AVAR_INPUT%0A%20%20BtnOpen%2C%20BtnClose%2C%20Stop%20%3A%20BOOL%3B%0A%20%20LsOpen%2C%20LsClosed%20%20%20%20%20%20%20%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20end%20limits%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20MotUp%2C%20MotDown%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%20Each%20limit%20stops%20its%20own%20direction%20only%20%2A%29%0AMotUp%20%20%20%3A%3D%20%28BtnOpen%20OR%20MotUp%29%20AND%20NOT%20BtnClose%20AND%20NOT%20Stop%0A%20%20%20%20%20%20%20%20%20%20%20AND%20NOT%20LsOpen%20AND%20NOT%20MotDown%3B%0AMotDown%20%3A%3D%20%28BtnClose%20OR%20MotDown%29%20AND%20NOT%20BtnOpen%20AND%20NOT%20Stop%0A%20%20%20%20%20%20%20%20%20%20%20AND%20NOT%20LsClosed%20AND%20NOT%20MotUp%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=PROGRAM%20UpDownLimits%0AVAR_INPUT%0A%20%20BtnOpen%2C%20BtnClose%2C%20Stop%20%3A%20BOOL%3B%0A%20%20LsOpen%2C%20LsClosed%20%20%20%20%20%20%20%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20end%20limits%20%2A%29%0AEND_VAR%0AVAR_OUTPUT%0A%20%20MotUp%2C%20MotDown%20%3A%20BOOL%3B%0AEND_VAR%0A%0A%28%2A%20Each%20limit%20stops%20its%20own%20direction%20only%20%2A%29%0AMotUp%20%20%20%3A%3D%20%28BtnOpen%20OR%20MotUp%29%20AND%20NOT%20BtnClose%20AND%20NOT%20Stop%0A%20%20%20%20%20%20%20%20%20%20%20AND%20NOT%20LsOpen%20AND%20NOT%20MotDown%3B%0AMotDown%20%3A%3D%20%28BtnClose%20OR%20MotDown%29%20AND%20NOT%20BtnOpen%20AND%20NOT%20Stop%0A%20%20%20%20%20%20%20%20%20%20%20AND%20NOT%20LsClosed%20AND%20NOT%20MotUp%3B%0A%0AEND_PROGRAM)

Process: Roller door

## What went wrong in the first version

The last `IF` stops both directions on either limit. Once the load reaches the top, `L1` stays on and cancels the DOWN command too, so the machine is stuck there.

## What changed

Each limit blocks only its own direction. The two outputs also block each other.

## Try this

1. Press OPEN and wait for the door to reach the top, then press CLOSE: it leaves the limit.
2. Put the fault back: add `AND NOT LsOpen` to the `MotDown` line and repeat step 1.
3. Force `Stop` in the watch table while the door moves.

## Code

```iecst
PROGRAM UpDownLimits
VAR_INPUT
  BtnOpen, BtnClose, Stop : BOOL;
  LsOpen, LsClosed        : BOOL;     (* end limits *)
END_VAR
VAR_OUTPUT
  MotUp, MotDown : BOOL;
END_VAR

(* Each limit stops its own direction only *)
MotUp   := (BtnOpen OR MotUp) AND NOT BtnClose AND NOT Stop
           AND NOT LsOpen AND NOT MotDown;
MotDown := (BtnClose OR MotDown) AND NOT BtnOpen AND NOT Stop
           AND NOT LsClosed AND NOT MotUp;

END_PROGRAM
```

The first version, as written in CODESYS: [original.st](original.st)

## بالعربي

<div dir="rtl">

**صعود ونزول بمحددات نهاية.** الشرط الأخير يوقف الاتجاهين عند أي محدد. عند الوصول للأعلى يبقى المحدد مفعّلاً ويلغي أمر النزول أيضاً، فتعلق الماكينة. الحل: كل محدد يمنع اتجاهه فقط.

</div>
