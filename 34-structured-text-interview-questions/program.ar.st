(* ==============================================================
   الدرس 34 · أسئلة المقابلات
   الفكرة: ثلاثة أسئلة مقابلة مشهورة كبرامج تعمل: زر واحد للتشغيل والإطفاء، تحكم بيدين، ومذبذب
   ============================================================== *)
PROGRAM InterviewQuiz
VAR_INPUT
  PB1, PB2 : BOOL;
  S1       : BOOL;
END_VAR
VAR_OUTPUT
  L1, L2, L3 : BOOL;
END_VAR
VAR
  Edge  : R_TRIG;
  T1    : TON;
  T2    : TON;
  Gap1  : TOF;
  Gap2  : TOF;
END_VAR

(* س1: زر واحد يشغّل ويطفئ. الجواب: حافة صاعدة ثم قلب *)
Edge(CLK := PB1);
IF Edge.Q THEN L1 := NOT L1; END_IF;

(* س2: تحكم بيدين. الزرّان خلال نصف ثانية من بعض، ويبقيان مضغوطين *)
Gap1(IN := PB1, PT := T#500ms);
Gap2(IN := PB2, PT := T#500ms);
IF PB1 AND PB2 AND (L2 OR (Gap1.Q AND Gap2.Q)) THEN L2 := TRUE; ELSE L2 := FALSE; END_IF;

(* س3: مذبذب بمؤقتين: 0.4 ثانية تشغيل و0.4 إطفاء *)
T1(IN := S1 AND NOT T2.Q, PT := T#400ms);
T2(IN := T1.Q, PT := T#400ms);
L3 := S1 AND T1.Q;

END_PROGRAM
