# CODESYS exercises: first version and fixed version

Five exercises I wrote in CODESYS V3.5 while learning, on the Control Win V3 soft PLC. Each folder keeps the first version, says what goes wrong in it, and gives a fixed version you can run in the browser.

| # | Exercise | بالعربي | The mistake |
|---|---|---|---|
| 01 | [Two-way traffic light](01-two-way-traffic-light/) | إشارة مرور باتجاهين | A count that is skipped after the first cycle |
| 02 | [Up and down with end limits](02-up-down-with-limits/) | صعود ونزول بمحددات نهاية | One limit blocks both directions |
| 03 | [Sequential start](03-sequential-start/) | تشغيل متسلسل | A timer called only while a button is held |
| 04 | [Stop, fill and go](04-stop-fill-and-go/) | توقف وتعبئة ثم حركة | Outputs that nothing turns off |
| 05 | [Blink without an endless loop](05-blink-without-a-loop/) | وميض بدون حلقة لا تنتهي | `WHILE TRUE` inside a scan |

The first versions were recovered from the saved CODESYS projects. Only an unused variable and a stray character were removed. The tests run both versions and check that each mistake is there in the first and gone in the second.

These are simulation exercises, not plant code. Do not use them to control equipment.
