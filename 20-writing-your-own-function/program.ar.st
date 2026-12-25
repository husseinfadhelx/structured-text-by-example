(* ==============================================================
   الدرس 20 · كتابة دالة
   الفكرة: الدالة صيغة واحدة تُستدعى لكل قياس؛ هنا نكتبها مرة لثلاث إشارات لنرى ما تختصره
   ============================================================== *)
PROGRAM ScaleInline
VAR_INPUT
  Start : BOOL;
  Stop  : BOOL;
  Level : REAL;
END_VAR
VAR_OUTPUT
  Pump  : BOOL;
  HiAlm : BOOL;
END_VAR
VAR
  (* مداخل وهمية لثلاثة مرسلات من نفس الخزان *)
  RawLevel, RawTemp, RawPress : REAL;
  Percent, DegC, Bar : REAL;
END_VAR

(* 1. الإشارات الخام 0 إلى 27648 *)
RawLevel := Level * 276.48;
RawTemp := 13824.0 + Level * 50.0;
RawPress := Level * 200.0;

(* 2. نفس الصيغة ثلاث مرات: هذا ما تختصره FUNCTION Scale *)
(* Out := Lo + Raw / 27648 * (Hi - Lo) *)
Percent := 0.0 + RawLevel / 27648.0 * (100.0 - 0.0);
DegC := -20.0 + RawTemp / 27648.0 * (120.0 - -20.0);
Bar := 0.0 + RawPress / 27648.0 * (10.0 - 0.0);

Pump := (Start OR Pump) AND NOT Stop AND Percent < 90.0;
HiAlm := DegC > 90.0 OR Bar > 6.0;

END_PROGRAM
