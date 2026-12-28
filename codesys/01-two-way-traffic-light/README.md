# Two-way traffic light

A one-second timer counts down from 30 and the count picks the lamps for both sides.

**[Run it in the browser](https://husseinfadhel.com/en/workshop/st-lab#code=PROGRAM%20TwoWayTraffic%0AVAR_OUTPUT%0A%20%20R1%2C%20Y1%2C%20G1%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20side%201%20%2A%29%0A%20%20R2%2C%20Y2%2C%20G2%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20side%202%20%2A%29%0AEND_VAR%0AVAR%0A%20%20Tick%20%20%3A%20TON%3B%0A%20%20C1%20%20%20%20%3A%20INT%20%3A%3D%2030%3B%20%20%20%20%20%28%2A%20seconds%20left%20in%20the%20cycle%20%2A%29%0A%20%20Go2%20%20%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%2030..21%3A%20side%202%20green%20%2A%29%0A%20%20To1%20%20%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%2020..16%3A%20change%20to%20side%201%20%2A%29%0A%20%20Go1%20%20%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%2015..6%3A%20side%201%20green%20%2A%29%0A%20%20To2%20%20%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%205..1%3A%20change%20to%20side%202%20%2A%29%0AEND_VAR%0A%0A%28%2A%20One%20pulse%20per%20second%20%2A%29%0ATick%28IN%20%3A%3D%20NOT%20Tick.Q%2C%20PT%20%3A%3D%20T%231s%29%3B%0AIF%20Tick.Q%20THEN%0A%20%20C1%20%3A%3D%20C1%20-%201%3B%0A%20%20IF%20C1%20%3C%3D%200%20THEN%20C1%20%3A%3D%2030%3B%20END_IF%3B%0AEND_IF%3B%0A%0A%28%2A%20Exactly%20one%20phase%20is%20true%20for%20every%20count%20%2A%29%0AGo2%20%3A%3D%20C1%20%3E%2020%3B%0ATo1%20%3A%3D%20C1%20%3C%3D%2020%20AND%20C1%20%3E%2015%3B%0AGo1%20%3A%3D%20C1%20%3C%3D%2015%20AND%20C1%20%3E%205%3B%0ATo2%20%3A%3D%20C1%20%3C%3D%205%3B%0A%0AR1%20%3A%3D%20Go2%20OR%20To1%3B%0AY1%20%3A%3D%20To1%20OR%20To2%3B%0AG1%20%3A%3D%20Go1%3B%0AR2%20%3A%3D%20Go1%20OR%20To2%3B%0AY2%20%3A%3D%20To1%20OR%20To2%3B%0AG2%20%3A%3D%20Go2%3B%0A%0AEND_PROGRAM)** · [بالعربي](https://husseinfadhel.com/ar/workshop/st-lab#code=PROGRAM%20TwoWayTraffic%0AVAR_OUTPUT%0A%20%20R1%2C%20Y1%2C%20G1%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20side%201%20%2A%29%0A%20%20R2%2C%20Y2%2C%20G2%20%3A%20BOOL%3B%20%20%20%20%20%28%2A%20side%202%20%2A%29%0AEND_VAR%0AVAR%0A%20%20Tick%20%20%3A%20TON%3B%0A%20%20C1%20%20%20%20%3A%20INT%20%3A%3D%2030%3B%20%20%20%20%20%28%2A%20seconds%20left%20in%20the%20cycle%20%2A%29%0A%20%20Go2%20%20%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%2030..21%3A%20side%202%20green%20%2A%29%0A%20%20To1%20%20%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%2020..16%3A%20change%20to%20side%201%20%2A%29%0A%20%20Go1%20%20%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%2015..6%3A%20side%201%20green%20%2A%29%0A%20%20To2%20%20%20%3A%20BOOL%3B%20%20%20%20%20%20%20%20%20%20%28%2A%205..1%3A%20change%20to%20side%202%20%2A%29%0AEND_VAR%0A%0A%28%2A%20One%20pulse%20per%20second%20%2A%29%0ATick%28IN%20%3A%3D%20NOT%20Tick.Q%2C%20PT%20%3A%3D%20T%231s%29%3B%0AIF%20Tick.Q%20THEN%0A%20%20C1%20%3A%3D%20C1%20-%201%3B%0A%20%20IF%20C1%20%3C%3D%200%20THEN%20C1%20%3A%3D%2030%3B%20END_IF%3B%0AEND_IF%3B%0A%0A%28%2A%20Exactly%20one%20phase%20is%20true%20for%20every%20count%20%2A%29%0AGo2%20%3A%3D%20C1%20%3E%2020%3B%0ATo1%20%3A%3D%20C1%20%3C%3D%2020%20AND%20C1%20%3E%2015%3B%0AGo1%20%3A%3D%20C1%20%3C%3D%2015%20AND%20C1%20%3E%205%3B%0ATo2%20%3A%3D%20C1%20%3C%3D%205%3B%0A%0AR1%20%3A%3D%20Go2%20OR%20To1%3B%0AY1%20%3A%3D%20To1%20OR%20To2%3B%0AG1%20%3A%3D%20Go1%3B%0AR2%20%3A%3D%20Go1%20OR%20To2%3B%0AY2%20%3A%3D%20To1%20OR%20To2%3B%0AG2%20%3A%3D%20Go2%3B%0A%0AEND_PROGRAM)

No matching process: watch and force the variables in the watch table.

## What went wrong in the first version

At 0 the program sets `C1` back to 30, and the next tick makes it 29. The `30:` branch never runs again, so after the first cycle side 2 never gets green. The lamps are also all off for the first second.

## What changed

The lamps are worked out from the count on every scan, using ranges instead of single values. No count can be missed, and the lamps are right from the first scan.

## Try this

1. Run the program and follow `G1` and `G2` in the watch table for more than 30 seconds: both sides get green in every cycle.
2. Change `C1 > 20` to `C1 > 25` and work out which phase gets longer before you run it.
3. Add one second of red on both sides before each green.

## Code

```iecst
PROGRAM TwoWayTraffic
VAR_OUTPUT
  R1, Y1, G1 : BOOL;     (* side 1 *)
  R2, Y2, G2 : BOOL;     (* side 2 *)
END_VAR
VAR
  Tick  : TON;
  C1    : INT := 30;     (* seconds left in the cycle *)
  Go2   : BOOL;          (* 30..21: side 2 green *)
  To1   : BOOL;          (* 20..16: change to side 1 *)
  Go1   : BOOL;          (* 15..6: side 1 green *)
  To2   : BOOL;          (* 5..1: change to side 2 *)
END_VAR

(* One pulse per second *)
Tick(IN := NOT Tick.Q, PT := T#1s);
IF Tick.Q THEN
  C1 := C1 - 1;
  IF C1 <= 0 THEN C1 := 30; END_IF;
END_IF;

(* Exactly one phase is true for every count *)
Go2 := C1 > 20;
To1 := C1 <= 20 AND C1 > 15;
Go1 := C1 <= 15 AND C1 > 5;
To2 := C1 <= 5;

R1 := Go2 OR To1;
Y1 := To1 OR To2;
G1 := Go1;
R2 := Go1 OR To2;
Y2 := To1 OR To2;
G2 := Go2;

END_PROGRAM
```

The first version, as written in CODESYS: [original.st](original.st)

## بالعربي

<div dir="rtl">

**إشارة مرور باتجاهين.** عند الصفر يرجع العدّاد إلى 30، وبعد ثانية يصير 29، فلا ينفذ فرع 30 مرة ثانية. النتيجة: الاتجاه الثاني لا يأخذ أخضر بعد الدورة الأولى. الحل: نحسب المصابيح من مدى العدّاد في كل دورة مسح.

</div>
