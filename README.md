# Structured Text by example

34 small PLC programs in IEC 61131-3 Structured Text, from the scan cycle to state machines, alarms and closed-loop control. Each one runs in your browser against a simulated process. No PLC and no install needed.

Every example has the program, a one-line idea, steps to try and a link that opens it ready to run in [ST Lab](https://husseinfadhel.com/en/workshop/st-lab). Comments come in English (`program.st`) and Arabic (`program.ar.st`).

## Examples

| # | Example | بالعربي | Process |
|---|---|---|---|
| 01 | [What is ST](01-what-is-structured-text/) | ما هي ST | Trainer (switches and lamps) |
| 02 | [The scan cycle](02-plc-scan-cycle/) | دورة المسح | Trainer (switches and lamps) |
| 03 | [Program organization units](03-program-organization-units/) | وحدات تنظيم البرنامج | Trainer (switches and lamps) |
| 04 | [Your first program](04-first-structured-text-program/) | أول برنامج | Tank |
| 05 | [Data types](05-data-types-in-structured-text/) | أنواع البيانات | Tank |
| 06 | [Declaring variables](06-declaring-variables-var-sections/) | تعريف المتغيرات | Conveyor |
| 07 | [Literals](07-literals-and-constants/) | القيم الحرفية | Trainer (switches and lamps) |
| 08 | [Type conversion and scaling](08-type-conversion-and-scaling/) | تحويل الأنواع والتدريج | Tank |
| 09 | [Assignment and arithmetic](09-assignment-and-arithmetic/) | الإسناد والحساب | Tank |
| 10 | [Boolean logic](10-boolean-and-bit-operations/) | المنطق والمقارنات | Trainer (switches and lamps) |
| 11 | [Standard functions](11-standard-functions-st/) | الدوال القياسية | Tank |
| 12 | [IF, ELSIF and ELSE](12-if-elsif-else/) | IF و ELSIF و ELSE | Trainer (switches and lamps) |
| 13 | [CASE and a state machine](13-case-statement-state-machine/) | CASE وآلة الحالات | Traffic light |
| 14 | [The FOR loop](14-for-loop-and-watchdog/) | حلقة FOR | Trainer (switches and lamps) |
| 15 | [The WHILE loop](15-while-repeat-exit-return/) | حلقة WHILE | Tank |
| 16 | [Edge detection](16-edge-detection-r-trig-f-trig/) | كشف الحافة | Trainer (switches and lamps) |
| 17 | [Timers](17-timers-ton-tof-tp/) | المؤقتات | Trainer (switches and lamps) |
| 18 | [Counters](18-counters-ctu-ctd-ctud/) | العدّادات | Conveyor |
| 19 | [SR and RS](19-sr-rs-flip-flops/) | SR و RS | Roller door |
| 20 | [Writing a function](20-writing-your-own-function/) | كتابة دالة | Tank |
| 21 | [Writing a function block](21-writing-a-function-block/) | كتابة كتلة وظيفية | Star-delta motor |
| 22 | [Arrays](22-arrays-in-structured-text/) | المصفوفات | Tank |
| 23 | [Structs and enums](23-structs-and-enums/) | الهياكل والتعدادات | Roller door |
| 24 | [References and pointers](24-references-and-pointers/) | المراجع والمؤشرات | Trainer (switches and lamps) |
| 25 | [The state machine pattern](25-state-machine-pattern/) | نمط آلة الحالات | Tank |
| 26 | [Alarm management](26-alarm-management-isa-18-2/) | إدارة الإنذارات | Tank |
| 27 | [Analogue signal processing](27-analog-signal-processing/) | معالجة الإشارة التناظرية | Tank |
| 28 | [Closed-loop control](28-pid-control-in-structured-text/) | التحكم المغلق | Tank |
| 29 | [Motors and valves in practice](29-motor-and-valve-control/) | المحركات والصمامات عملياً | Star-delta motor |
| 30 | [ST on every platform](30-structured-text-by-vendor/) | ST عند كل الشركات | Conveyor |
| 31 | [Testing and debugging](31-testing-and-debugging-st/) | الاختبار وإيجاد الأخطاء | Roller door |
| 32 | [Style guide](32-structured-text-style-guide/) | دليل الأسلوب | Traffic light |
| 33 | [Final project](33-final-project-tank-station/) | المشروع النهائي | Tank |
| 34 | [Interview questions](34-structured-text-interview-questions/) | أسئلة المقابلات | Trainer (switches and lamps) |

## CODESYS exercises

[`codesys/`](codesys/) holds five programs written in CODESYS V3.5: a two-way traffic light, up and down with end limits, a sequential start, a stop-and-fill station and a blinker. Each one shows the first version, the mistake in it and the fixed version.

## How to use them

1. Open an example and press **Run it in the browser**.
2. Press **Download & run**, then follow the steps under **Try this**.
3. Change one line and see what happens.

The programs belong to a free course that explains each idea in full: [Structured Text course](https://husseinfadhel.com/en/learn/structured-text).

## Limits

- These are teaching examples. Do not use them to control equipment.
- They stay inside the part of the language ST Lab supports, so lessons on arrays, structs, functions and pointers show the idea with plain variables.
- Vendors differ in timer calls, type conversion and libraries. Compile and test in your own tool.

## Tests

`npm test` compiles and runs all the programs with the ST Lab interpreter (`test/interpreter.js`, Node 20 or later, no dependencies).

## بالعربي

34 برنامج PLC صغير بلغة Structured Text، من دورة المسح إلى آلات الحالة والإنذارات. كل برنامج يعمل من متصفحك على عملية محاكاة، ومعه نسخة بتعليقات عربية. الشرح الكامل في [دورة Structured Text المجانية](https://husseinfadhel.com/ar/learn/structured-text).

## Author

Hussein Fadhel Al-Ali, control, automation and IIoT engineer, Basra, Iraq. [husseinfadhel.com](https://husseinfadhel.com)

## Licence

MIT, see [LICENSE](LICENSE). Not affiliated with or endorsed by any PLC vendor.
