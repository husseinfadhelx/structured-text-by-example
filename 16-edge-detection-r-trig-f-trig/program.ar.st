(* ==============================================================
   الدرس 16 · كشف الحافة
   الفكرة: R_TRIG يعطي نبضة لمسح واحد عند الضغط، فزر واحد يشغّل ويطفئ، والعدّ يزيد واحداً فقط
   ============================================================== *)
PROGRAM EdgeDemo
VAR_INPUT
  PB1 : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Rise    : R_TRIG;   (* حافة صاعدة: لحظة الضغط *)
  Fall    : F_TRIG;   (* حافة هابطة: لحظة الترك *)
  Presses : INT;      (* يعدّ الضغطات بالحافة *)
  Scans   : INT;      (* يعدّ مسحات الضغط بلا حافة *)
  Flash   : TP;
END_VAR

Rise(CLK := PB1);
Fall(CLK := PB1);

(* 1. زر واحد يقلب L1 عند كل ضغطة *)
IF Rise.Q THEN L1 := NOT L1; END_IF;

(* 2. الفرق بين العدّ بالحافة والعدّ بلا حافة *)
IF Rise.Q THEN Presses := Presses + 1; END_IF;
IF PB1 THEN Scans := Scans + 1; END_IF;
L2 := PB1;

(* 3. عند الترك: وميض نصف ثانية *)
Flash(IN := Fall.Q, PT := T#500ms);
L3 := Flash.Q;

END_PROGRAM
