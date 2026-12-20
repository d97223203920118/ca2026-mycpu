# CA2026 Lab3 T2: RV32IM

Student ID: Q36151419
Repository: https://github.com/d97223203920118/ca2026-mycpu

## 1. Test logs

### `make test` (summary lines)

```text
[info] Run completed in 6 minutes, 39 seconds.
[info] Total number of tests run: 70
[info] Suites: completed 14, aborted 0
[info] Tests: succeeded 70, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 402 s (0:06:42.0), completed Dec 20, 2026, 9:10:39 PM
```

### `make test-riscv-tests`
```text
cd /home/used97223203/ca2026-mycpu && MUTANT= sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "rv32im/testOnly mycpu.rv32im.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T2 core
[info] - should pass every rv32ui test of the bootcamp and every rv32um test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info] Run completed in 17 seconds, 495 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 19 s, completed Dec 20, 2026, 9:11:20 PM
```
### `make test-riscv-tests MUTANT=sra` (must fail)
```text
cd /home/used97223203/ca2026-mycpu && MUTANT=sra sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "rv32im/testOnly mycpu.rv32im.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T2 core
[info] - should pass every rv32ui test of the bootcamp and every rv32um test (mutant sra: must fail) *** FAILED ***
[info]   List("rv32ui-lui: instruction 6 (cycle 7):
[info]     core:  80000018  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000018  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     before it:
[info]       80000008  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000000c  04709a63  bne ra, t2, 0x80000060
[info]       80000010  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000014  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "rv32ui-sra: instruction 9 (cycle 10):
[info]     core:  80000024  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000024  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     before it:
[info]       80000014  58771463  bne a4, t2, 0x8000059c
[info]       80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000001c  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       80000020  00100613  addi a2, zero, 1         a2 <- 0x00000001", "rv32ui-srai: instruction 7 (cycle 8):
[info]     core:  8000001c  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 8000001c  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     before it:
[info]       8000000c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000010  2a771463  bne a4, t2, 0x800002b8
[info]       80000014  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000018  800006b7  lui a3, 0x80000          a3 <- 0x80000000") was not empty
[info]   rv32ui-lui: instruction 6 (cycle 7):
[info]     core:  80000018  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000018  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     before it:
[info]       80000008  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000000c  04709a63  bne ra, t2, 0x80000060
[info]       80000010  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000014  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]   rv32ui-sra: instruction 9 (cycle 10):
[info]     core:  80000024  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000024  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     before it:
[info]       80000014  58771463  bne a4, t2, 0x8000059c
[info]       80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000001c  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       80000020  00100613  addi a2, zero, 1         a2 <- 0x00000001
[info]   rv32ui-srai: instruction 7 (cycle 8):
[info]     core:  8000001c  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 8000001c  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     before it:
[info]       8000000c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000010  2a771463  bne a4, t2, 0x800002b8
[info]       80000014  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000018  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:32)
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info] Run completed in 16 seconds, 878 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.rv32im.RiscvTestsSpec
[error] (rv32im / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 18 s, completed Dec 20, 2026, 9:11:47 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```
### `make test-riscv-tests MUTANT=no-sign-fix` (must fail)
```text
cd /home/used97223203/ca2026-mycpu && MUTANT=no-sign-fix sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "rv32im/testOnly mycpu.rv32im.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T2 core
[info] - should pass every rv32ui test of the bootcamp and every rv32um test (mutant no-sign-fix: must fail) *** FAILED ***
[info]   List("rv32um-div: instruction 9 (cycle 78):
[info]     core:  80000024  02c5c733  div a4, a1, a2           a4 <- 0x00000003
[info]     model: 80000024  02c5c733  div a4, a1, a2           a4 <- 0xfffffffd
[info]     fields that differ:
[info]       rdValue: core 0x00000003, model 0xfffffffd
[info]     before it:
[info]       80000014  0c771463  bne a4, t2, 0x800000dc
[info]       80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000001c  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       80000020  00600613  addi a2, zero, 6         a2 <- 0x00000006", "rv32um-rem: instruction 9 (cycle 78):
[info]     core:  80000024  02c5e733  rem a4, a1, a2           a4 <- 0x00000002
[info]     model: 80000024  02c5e733  rem a4, a1, a2           a4 <- 0xfffffffe
[info]     fields that differ:
[info]       rdValue: core 0x00000002, model 0xfffffffe
[info]     before it:
[info]       80000014  0c771463  bne a4, t2, 0x800000dc
[info]       80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000001c  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       80000020  00600613  addi a2, zero, 6         a2 <- 0x00000006") was not empty
[info]   rv32um-div: instruction 9 (cycle 78):
[info]     core:  80000024  02c5c733  div a4, a1, a2           a4 <- 0x00000003
[info]     model: 80000024  02c5c733  div a4, a1, a2           a4 <- 0xfffffffd
[info]     fields that differ:
[info]       rdValue: core 0x00000003, model 0xfffffffd
[info]     before it:
[info]       80000014  0c771463  bne a4, t2, 0x800000dc
[info]       80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000001c  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       80000020  00600613  addi a2, zero, 6         a2 <- 0x00000006
[info]   rv32um-rem: instruction 9 (cycle 78):
[info]     core:  80000024  02c5e733  rem a4, a1, a2           a4 <- 0x00000002
[info]     model: 80000024  02c5e733  rem a4, a1, a2           a4 <- 0xfffffffe
[info]     fields that differ:
[info]       rdValue: core 0x00000002, model 0xfffffffe
[info]     before it:
[info]       80000014  0c771463  bne a4, t2, 0x800000dc
[info]       80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       8000001c  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       80000020  00600613  addi a2, zero, 6         a2 <- 0x00000006 (RiscvTestsSpec.scala:32)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 6 of 8 passed
[info] Run completed in 17 seconds, 739 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.rv32im.RiscvTestsSpec
[error] (rv32im / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 19 s, completed Dec 20, 2026, 9:12:38 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```
### `make test-programs`
```text
  TOPGEN   rv32im/runMain mycpu.rv32im.Emit /home/used97223203/ca2026-mycpu/build/t2/gen uartDivider=16 divLatency=34
  VERILATE /home/used97223203/ca2026-mycpu/build/t2/Vsim
  CXXWARN  main.cpp elf.cpp obs.cpp uart.cpp vga.cpp phone.cpp
PASS add (exit 0, 1 lines, cycles=570 instret=570)
PASS lw (exit 0, 1 lines, cycles=355 instret=355)
PASS beq (exit 0, 1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, 6 lines, cycles=2552640 instret=2552640)
PASS quicksort (exit 0, 2 lines, cycles=26150 instret=25606)
PASS sb (exit 0, 11 lines, cycles=14661 instret=10037)
PASS strings (exit 0, 9 lines, cycles=13602 instret=8570)
PASS muldiv (exit 0, 31 lines, cycles=176920 instret=92354)
PASS jit (exit 42, 1 lines, cycles=792 instret=792)
PASS qrcode (exit 0, 132 lines, cycles=3704176 instret=3205294)
PASS dhrystone (exit 0, 17 lines, cycles=272217 instret=270653)
PASS duremark (exit 0, 7 lines, cycles=941560 instret=938432)
PASS quiz-arith (exit 0, 7 lines, cycles=3567272 instret=3287248)
PASS quiz-sine (exit 0, 5 lines, cycles=4574111 instret=4570983)
PASS quiz-nn (exit 0, 7 lines, cycles=3529454 instret=3521430)
PASS quiz-enc (exit 0, 11 lines, cycles=4414445 instret=4410705)
check-model (expected): PASS (16 programs, T2, rv32im)
```
### `make check-rv32emu`
```text
PASS add (exit 0, a0 0, 1 lines, cycles=570 instret=570)
PASS lw (exit 0, a0 0, 1 lines, cycles=355 instret=355)
PASS beq (exit 0, a0 0, 1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2552640 instret=2552640)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=26150 instret=25606)
PASS sb (exit 0, a0 0, 11 lines, cycles=14661 instret=10037)
PASS strings (exit 0, a0 0, 9 lines, cycles=13602 instret=8570)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=176920 instret=92354)
PASS jit (exit 42, a0 42, 1 lines, cycles=792 instret=792)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=3704176 instret=3205294)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=272217 instret=270653)
PASS duremark (exit 0, a0 0, 7 lines, cycles=941560 instret=938432)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=3567272 instret=3287248)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=4574111 instret=4570983)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=3529454 instret=3521430)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=4414445 instret=4410705)
check-model (rv32emu): PASS (16 programs, T2, rv32im)
```
### `make cosim-programs`
```text
  RUN      quicksort (+retire-log)
  RUN      sb (+retire-log)
  RUN      strings (+retire-log)
  RUN      muldiv (+retire-log)
  RUN      qrcode (+retire-log)
  RUN      dhrystone (+retire-log)
  RUN      duremark (+retire-log)
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS quicksort: 25606 records in 26150 cycles (544 without a record) agree with the golden model, exit 0
[info] PASS sb: 10037 records in 14661 cycles (4624 without a record) agree with the golden model, exit 0
[info] PASS strings: 8570 records in 13602 cycles (5032 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92354 records in 176920 cycles (84566 without a record) agree with the golden model, exit 0
[info] PASS qrcode: 3205294 records in 3704176 cycles (498882 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 270653 records in 272217 cycles (1564 without a record) agree with the golden model, exit 0
[info] PASS duremark: 938432 records in 941560 cycles (3128 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 3287248 records in 3567272 cycles (280024 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 4570983 records in 4574111 cycles (3128 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 3521430 records in 3529454 cycles (8024 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4410705 records in 4414445 cycles (3740 without a record) agree with the golden model, exit 0
  RUN      fibonacci (+retire-log)
  RUN      jit (+retire-log)
[info] PASS fibonacci: 2552640 records in 2552640 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS jit: 792 records in 792 cycles (0 without a record) agree with the golden model, exit 42
```

### `make check-uart`

```text
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16731 instret=16595
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11768 instret=11632
check-model (uart): PASS
```

## 2. Benchmark report

`build/bench/t2.csv` from `make bench`:

```text
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit
T2,div34,rv32i,dhrystone,244583,244582,1.000,1163,DMIPS/MHz*1000,276699,276699,1.000,0
T2,div34,rv32i,duremark,1909742,1909844,1.000,10472,DureMark/MHz*1000,1940413,1940413,1.000,0
T2,div34,rv32i,qrcode-table-L,1071315,1071306,1.000,-,-,5569372,5569372,1.000,0
T2,div34,rv32i,qrcode-table-M,1061134,1061125,1.000,-,-,5569372,5569372,1.000,0
T2,div34,rv32i,qrcode-table-Q,1455952,1455943,1.000,-,-,5569372,5569372,1.000,0
T2,div34,rv32i,qrcode-table-H,1881639,1881630,1.000,-,-,5569372,5569372,1.000,0
T2,div34,rv32i,qrcode-bitwise-L,1136205,1136196,1.000,-,-,5951223,5951223,1.000,0
T2,div34,rv32i,qrcode-bitwise-M,1170105,1170096,1.000,-,-,5951223,5951223,1.000,0
T2,div34,rv32i,qrcode-bitwise-Q,1576484,1576475,1.000,-,-,5951223,5951223,1.000,0
T2,div34,rv32i,qrcode-bitwise-H,1972512,1972503,1.000,-,-,5951223,5951223,1.000,0
T2,div34,rv32im,dhrystone,243083,243082,1.000,1170,DMIPS/MHz*1000,272217,270653,1.006,0
T2,div34,rv32im,duremark,921043,921145,1.000,21714,DureMark/MHz*1000,941560,938432,1.003,0
T2,div34,rv32im,qrcode-table-L,722306,630123,1.146,-,-,3704176,3205294,1.156,0
T2,div34,rv32im,qrcode-table-M,730274,637717,1.145,-,-,3704176,3205294,1.156,0
T2,div34,rv32im,qrcode-table-Q,959320,825487,1.162,-,-,3704176,3205294,1.156,0
T2,div34,rv32im,qrcode-table-H,1200144,1023199,1.173,-,-,3704176,3205294,1.156,0
T2,div34,rv32im,qrcode-bitwise-L,787187,695004,1.133,-,-,4086062,3587112,1.139,0
T2,div34,rv32im,qrcode-bitwise-M,839236,746679,1.124,-,-,4086062,3587112,1.139,0
T2,div34,rv32im,qrcode-bitwise-Q,1079847,946014,1.141,-,-,4086062,3587112,1.139,0
T2,div34,rv32im,qrcode-bitwise-H,1291021,1114076,1.159,-,-,4086062,3587112,1.139,0
T2,div66,rv32im,dhrystone,243083,243082,1.000,1170,DMIPS/MHz*1000,273689,270653,1.011,0
T2,div66,rv32im,duremark,921043,921145,1.000,21714,DureMark/MHz*1000,944504,938432,1.006,0
T2,div66,rv32im,qrcode-table-L,809058,630123,1.284,-,-,4173866,3205316,1.302,0
T2,div66,rv32im,qrcode-table-M,817378,637717,1.282,-,-,4173866,3205316,1.302,0
T2,div66,rv32im,qrcode-table-Q,1085272,825487,1.315,-,-,4173866,3205316,1.302,0
T2,div66,rv32im,qrcode-table-H,1366672,1023199,1.336,-,-,4173866,3205316,1.302,0
T2,div66,rv32im,qrcode-bitwise-L,873939,695004,1.257,-,-,4555662,3587112,1.270,0
T2,div66,rv32im,qrcode-bitwise-M,926340,746679,1.241,-,-,4555662,3587112,1.270,0
T2,div66,rv32im,qrcode-bitwise-Q,1205799,946014,1.275,-,-,4555662,3587112,1.270,0
T2,div66,rv32im,qrcode-bitwise-H,1457549,1114076,1.308,-,-,4555662,3587112,1.270,0
```

## 3. Bootcamp patch

`build/bootcamp.patch` from `make bootcamp-patch` (7 files, against `1fdc4d1b0071`):

```diff
diff --git a/riscv/src/main/scala/riscv/Alu.scala b/riscv/src/main/scala/riscv/Alu.scala
index a0768e5..f5948cf 100644
--- a/riscv/src/main/scala/riscv/Alu.scala
+++ b/riscv/src/main/scala/riscv/Alu.scala
@@ -14,5 +14,39 @@ class Alu(width: Int = 32) extends Module {
     val out = Output(UInt(width.W))
   })

-  io.out := ??? // Exercise: compute `a op b` for every AluOp
-}
+  val shiftAmt = io.b(log2Ceil(width) - 1, 0)
+
+  // 依功能分組預先計算結果
+  val arithRes = Mux(io.op === AluOp.Sub, io.a - io.b, io.a + io.b)
+  val cmpRes   = Mux(io.op === AluOp.Slt, io.a.asSInt < io.b.asSInt, io.a < io.b).asUInt
+
+  // 預設輸出
+  io.out := 0.U
+
+  switch(io.op) {
+    is(AluOp.Add, AluOp.Sub) {
+      io.out := arithRes
+    }
+    is(AluOp.Slt, AluOp.Sltu) {
+      io.out := cmpRes
+    }
+    is(AluOp.Sll) {
+      io.out := (io.a << shiftAmt)(width - 1, 0)
+    }
+    is(AluOp.Srl) {
+      io.out := io.a >> shiftAmt
+    }
+    is(AluOp.Sra) {
+      io.out := (io.a.asSInt >> shiftAmt).asUInt
+    }
+    is(AluOp.Xor) {
+      io.out := io.a ^ io.b
+    }
+    is(AluOp.Or) {
+      io.out := io.a | io.b
+    }
+    is(AluOp.And) {
+      io.out := io.a & io.b
+    }
+  }
+}
\ No newline at end of file
diff --git a/riscv/src/main/scala/riscv/BranchUnit.scala b/riscv/src/main/scala/riscv/BranchUnit.scala
index 63f9972..1b7c7d0 100644
--- a/riscv/src/main/scala/riscv/BranchUnit.scala
+++ b/riscv/src/main/scala/riscv/BranchUnit.scala
@@ -15,5 +15,13 @@ class BranchUnit extends Module {
     val taken  = Output(Bool())
   })

-  io.taken := ??? // Exercise: compare a and b as funct3 says
+ io.taken := false.B
+  switch(io.funct3) {
+    is("b000".U) { io.taken := io.a === io.b }
+    is("b001".U) { io.taken := io.a =/= io.b }
+    is("b100".U) { io.taken := io.a.asSInt < io.b.asSInt }
+    is("b101".U) { io.taken := io.a.asSInt >= io.b.asSInt }
+    is("b110".U) { io.taken := io.a < io.b }
+    is("b111".U) { io.taken := io.a >= io.b }
+  }
 }
diff --git a/riscv/src/main/scala/riscv/DecodeRows.scala b/riscv/src/main/scala/riscv/DecodeRows.scala
index ba5d732..f9a9d1c 100644
--- a/riscv/src/main/scala/riscv/DecodeRows.scala
+++ b/riscv/src/main/scala/riscv/DecodeRows.scala
@@ -28,7 +28,7 @@ object DecodeRows {
     "BLT"   -> branch,
     "BGE"   -> branch,
     "BLTU"  -> branch,
-    "BGEU"  -> ??? /* Exercise */,
+    "BGEU"  -> branch,
     "LB"    -> load,
     "LH"    -> load,
     "LW"    -> load,
@@ -39,7 +39,7 @@ object DecodeRows {
     "SW"    -> store,
     "ADDI"  -> imm(Add),
     "SLTI"  -> imm(Slt),
-    "SLTIU" -> ??? /* Exercise */,
+    "SLTIU" -> imm(Sltu),
     "XORI"  -> imm(Xor),
     "ORI"   -> imm(Or),
     "ANDI"  -> imm(And),
@@ -54,7 +54,7 @@ object DecodeRows {
     "SLTU"   -> reg(Sltu),
     "XOR"    -> reg(Xor),
     "SRL"    -> reg(Srl),
-    "SRA"    -> ??? /* Exercise */,
+    "SRA"    -> reg(Sra),
     "OR"     -> reg(Or),
     "AND"    -> reg(And),
     "FENCE"  -> Row(Kind.Fence), // a no-op here: nothing else matters
diff --git a/riscv/src/main/scala/riscv/Forward.scala b/riscv/src/main/scala/riscv/Forward.scala
index 70f5c12..817f93e 100644
--- a/riscv/src/main/scala/riscv/Forward.scala
+++ b/riscv/src/main/scala/riscv/Forward.scala
@@ -22,5 +22,9 @@ class Forward extends Module {
     val value    = Output(UInt(32.W))
   })

-  io.value := ??? // Exercise
+  val fromExMem = io.exMem.valid && io.exMem.bits.rd === io.rs && io.rs =/= 0.U
+  val fromMemWb = io.memWb.valid && io.memWb.bits.rd === io.rs && io.rs =/= 0.U
+  io.value := Mux(fromExMem, io.exMem.bits.value,
+              Mux(fromMemWb, io.memWb.bits.value,
+                             io.regValue))
 }
diff --git a/riscv/src/main/scala/riscv/LoadExtend.scala b/riscv/src/main/scala/riscv/LoadExtend.scala
index b4cc65f..0dc731e 100644
--- a/riscv/src/main/scala/riscv/LoadExtend.scala
+++ b/riscv/src/main/scala/riscv/LoadExtend.scala
@@ -17,5 +17,13 @@ class LoadExtend extends Module {
     val value  = Output(UInt(32.W))
   })

-  io.value := ??? // Exercise: shift the bytes down, then extend them as funct3 says
+  val shifted = io.rdata >> (io.offset ## 0.U(3.W)) // offset * 8
+  val b = shifted(7, 0)
+  val h = shifted(15, 0)
+  io.value := MuxLookup(io.funct3, io.rdata)(Seq(
+    0.U -> Cat(Fill(24, b(7)), b),
+    1.U -> Cat(Fill(16, h(15)), h),
+    4.U -> Cat(0.U(24.W), b),
+    5.U -> Cat(0.U(16.W), h)
+  ))
 }
diff --git a/riscv/src/main/scala/riscv/PipelineFlush.scala b/riscv/src/main/scala/riscv/PipelineFlush.scala
index 52549ec..1a429c8 100644
--- a/riscv/src/main/scala/riscv/PipelineFlush.scala
+++ b/riscv/src/main/scala/riscv/PipelineFlush.scala
@@ -19,7 +19,7 @@ class PipelineFlush extends Module {
     val flushExMem = Output(Bool()) // the instruction in EX does not enter MEM
   })

-  io.flushIfId  := ??? // Exercise
-  io.flushIdEx  := ??? // Exercise
-  io.flushExMem := ??? // Exercise
+  io.flushIfId  := io.redirect || io.halt
+  io.flushIdEx  := io.redirect || io.halt
+  io.flushExMem := io.halt // the jump or branch in EX itself goes on
 }
diff --git a/riscv/src/main/scala/riscv/UartTx.scala b/riscv/src/main/scala/riscv/UartTx.scala
index ebf18c8..ce31e7f 100644
--- a/riscv/src/main/scala/riscv/UartTx.scala
+++ b/riscv/src/main/scala/riscv/UartTx.scala
@@ -22,12 +22,12 @@ class UartTx(divider: Int) extends Module {
   io.txd  := Mux(io.busy, frame(0), true.B)

   when(!io.busy && io.send.valid) {
-    frame := ??? // Exercise: the stop bit, the data, and the start bit (sent first)
+    frame := Cat(1.U(1.W), io.send.bits, 0.U(1.W)) // Exercise: the stop bit, the data, and the start bit (sent first)
     left  := 10.U
     count := (divider - 1).U
   }.elsewhen(io.busy) {
     when(count === 0.U) {
-      frame := ??? // Exercise: the next bit to bit 0
+      frame := frame >> 1 // Exercise: the next bit to bit 0
       left  := left - 1.U
       count := (divider - 1).U
     }.otherwise(count := count - 1.U)
```

## 4. Two exercises explained

### 4.1 Exercise 2.5: divider request, busy period, and response

The trace was generated with:

```text
make sim ELF=../build/q1/sw/mycpu/rv32im/qrcode.elf \
  SIM_ARGS="+trace=q3.fst +trace-start=8600"
```

![Request accepted](attachments/t2-q3-request.png)

![First and second divider iterations](attachments/t2-q3-iteration.png)

![Response and next PC](attachments/t2-q3-response.png)

The second division is at `pc=0x80000da4`. The trace uses 2 ps per clock cycle,
with rising edges at odd ps. The relevant signals are
`fetch_io_pc_probe`, `completes`, `io_wen`, `io_req_valid`, `io_req_ready`,
`io_resp_valid`, `io_busy`, `quotient`, and `remainder`.

| Time | Event and signal values |
|---:|---|
| 25489 ps | PC becomes `0x80000da4`; `io_req_valid=1` and `io_req_ready=1`, so the request is accepted. |
| 25491 ps onward | The divider is busy: `io_busy=1`, `io_req_ready=0`; the PC remains `0x80000da4` and `io_wen=0`. |
| 25493 ps | After the setup cycle, `quotient=0x00000022`, `remainder=0`. |
| 25495 ps | After the next iteration, `quotient=0x00000044`, `remainder=0`. |
| 25497 ps | After the next iteration, `quotient=0x00000088`, `remainder=0`. |
| 25557--25559 ps | `io_resp_valid=1` and `completes=1`; the divider answer is accepted. |
| 25559 ps onward | The PC advances to `0x80000da8` and the next instruction can execute. |

The request-to-response time is:

```text
25557 - 25489 = 68 ps = 34 cycles
```

The PC stays on the division instruction and `io_wen` stays low during the
busy interval. Thus the CPU neither writes a destination register nor advances
past the division before `io_resp_valid` arrives.

### 4.2 Exercise 2.6: `done` must wait for the divider response

This exercise is a separate experiment from the Q3 CPU-level experiment. It
changes `Execute.scala`, not `CPU.scala`. The incorrect line in
`Execute.scala` is:

```scala
io.done := !io.m.div || divider.io.req.ready
```

The correction is:

```scala
io.done := !io.m.div || divider.io.resp.valid
```

`req.ready` means that the idle divider can accept a request; it does not mean
that the quotient and remainder are ready. With the incorrect line, the execute
stage reports `done` in the issue cycle. The CPU can then write an old result
and advance the PC while the divider is still busy. The correct condition waits
for the response handshake.

The run that shows the bug puts the original line back, runs `make test`, and
restores the fix:

```text
F=src/main/scala/mycpu/rv32im/Execute.scala
sed -i 's/io.m.div || divider.io.resp.valid/io.m.div || divider.io.req.ready/' $F
make test 2>&1 | tee ../build/report/t2/ex26-bug.log | tail -15
sed -i 's/io.m.div || divider.io.req.ready/io.m.div || divider.io.resp.valid/' $F
```

With the original line, 24 of 70 tests fail
(`Tests: succeeded 46, failed 24`). The first failure in the log is in
`T2CpuSpec`:

```text
[info] - should hold the PC, the registers and the data port while the divider is busy, and retire each division once *** FAILED ***
[info]   chisel3.simulator.FailedExpectationException: Failed Expectation
[info] ---------------------------------------------------------------------------
[info] Observed value: 'Bool(true)'
[info] Expected value: 'Bool(false)'
[info] div at index 3 (DIV_LATENCY = 34), cycle 0 of 34 (cycle 3 of the run): retire @[2-rv32im/src/test/scala/mycpu/rv32im/T2CpuSpec.scala:147:33]
```

The signal is `retire`, in cycle 0 of the division (cycle 3 of the run): it is
`true` where it must be `false`, so the division retires in its issue cycle.
The value it retires is not the quotient, as the next failure shows:

```text
[info] - should halt for T1's causes, right after a division too *** FAILED ***
[info]   ecall (DIV_LATENCY = 34): instruction 3 (cycle 4):
[info]     core:  8000000c  02c5c533  div a0, a1, a2           a0 <- 0x00000000
[info]     model: 8000000c  02c5c533  div a0, a1, a2           a0 <- 0x00000009
```

With `resp.valid`, `done` and so `retire` stay low until the divider answers,
and all 70 tests pass.

For the fixed design, `io_req_valid` and `io_req_ready` are high only for
the request handshake. Then `io_busy=1`, `io_req_ready=0`, the PC remains
at `0x80000da4`, and `completes=0` until `io_resp_valid=1`. If the
wrong `req.ready` condition is used, completion, writeback, and PC advance
can occur in the request cycle.

## 5. Questions

Assigned parameters:

```text
T2.Q1.QR_TEXT = MYCPU Q36151419 145
T2.Q2.LOOPS   = 1300
```

Division latency from the README:

| Request | `DIV_LATENCY=34` | `DIV_LATENCY=66` |
|---|---:|---:|
| ordinary division | 34 cycles | 66 cycles |
| division by zero | 1 cycle | 1 cycle |
| signed overflow (`div`, `rem`) | 1 cycle | 1 cycle |

### Q1. Counting divisions without looking at them

Commands:

```text
make -C ../software qrcode ARCH=rv32im \
  QR_TEXT='MYCPU Q36151419 145' BUILD=../build/q1
make sim ELF=../build/q1/sw/mycpu/rv32im/qrcode.elf \
  SIM_ARGS=+retire-log=q1-div34.log
make sim DIV_LATENCY=66 ELF=../build/q1/sw/mycpu/rv32im/qrcode.elf
```

The measured results are:

| Model | cycles | instret | `perf: ecc=H cycles` | `perf: ecc=H instret` |
|---|---:|---:|---:|---:|
| `DIV_LATENCY=34` | 2336806 | 2063990 | 725544 | 626697 |
| `DIV_LATENCY=66` | 2593574 | 2063990 | 818568 | 626697 |

#### Special-case cost

The special-case measurement used the `muldiv` program with both divider
latencies:

```text
make -C ../software muldiv ARCH=rv32im BUILD=../build/q1sc
make sim ELF=../build/q1sc/sw/mycpu/rv32im/muldiv.elf \
  SIM_ARGS=+retire-log=sc-div34.log
make sim DIV_LATENCY=66 \
  ELF=../build/q1sc/sw/mycpu/rv32im/muldiv.elf \
  SIM_ARGS=+retire-log=sc-div66.log
```

Both models completed and printed the same result, with:

```text
hash=0xa1786b94
```

| Model | cycles | instret |
|---|---:|---:|
| `DIV_LATENCY=34` | 176920 | 92354 |
| `DIV_LATENCY=66` | 256472 | 92354 |

The retire-log statistics are:

| Model | ordinary divisions | special cases |
|---|---:|---:|
| 34 | `2486 * idle 34` | `42 * idle 1` |
| 66 | `2486 * idle 66` | `42 * idle 1` |

The cycle/instruction differences verify the counts exactly:

```text
34: 176920 - 92354 = 84566 = 2486*34 + 42*1
66: 256472 - 92354 = 164118 = 2486*66 + 42*1
```

Thus the special-case operation really costs one cycle in both models, while
ordinary divisions use the configured 34 or 66 cycles. The identical `instret`
values are expected because changing the divider latency inserts only `idle`
cycles; it does not change the retired instruction stream.

#### Number of ordinary divisions and special cases

Let `N` be the number of ordinary divisions and `S` the number of special
cases. The extra cycle counts are:

```text
D34 = cycles - instret = 2336806 - 2063990 = 272816
D66 = cycles - instret = 2593574 - 2063990 = 529584
```

Using the latency table:

```text
D34 = 34N + 1S
D66 = 66N + 1S
D66 - D34 = 32N = 529584 - 272816 = 256768
N = 256768 / 32 = 8024
S = 272816 - 34*8024 = 0
```

Therefore the run contains **8024 ordinary divisions and no special-case
division**. The instruction count is identical in the two models because
changing `DIV_LATENCY` inserts or removes `idle` cycles; it does not change the
retired instruction stream.

#### Retire-log confirmation

The disassembly contains **27** division instruction addresses, not 28.
The retire log gives:

```text
$ grep -c -F -f <(sed 's/^/pc=/' div-pcs.txt) q1-div34.log
8024
$ grep '^idle' q1-div34.log | sort | uniq -c
   8024 idle 34
```

The 8024 matching instruction records and 8024 `idle 34` records agree with
the algebra above: every executed division is ordinary, and every one uses
the 34-cycle divider latency.

### Q2. When is libgcc faster than the divider?

Commands:

```text
make -C ../software dhrystone LOOPS=1300 ARCH=rv32i BUILD=../build/q2
make -C ../software dhrystone LOOPS=1300 ARCH=rv32im BUILD=../build/q2
make sim ELF=../build/q2/sw/mycpu/rv32i/dhrystone.elf \
  SIM_ARGS=+retire-log=q2-rv32i.log
make sim ELF=../build/q2/sw/mycpu/rv32im/dhrystone.elf \
  SIM_ARGS=+retire-log=q2-rv32im.log
```

Results on the 34-cycle model:

| Arch | `perf: cycles` | `perf: instret` | `perf: cycles/loop` | DMIPS/MHz*1000 | harness cycles | harness instret |
|---|---:|---:|---:|---:|---:|---:|
| rv32i | 635783 | 635782 | 489 | 1163 | 668403 | 668403 |
| rv32im | 631883 | 631882 | 486 | 1170 | 661071 | 659507 |

Hardware M changes the timed `perf: cycles` by only:

```text
635783 - 631883 = 3900 cycles
```

#### Why the M extension changes `perf: cycles` only a little

The program has 1300 loop iterations, but the whole `rv32im` run executes
only 46 division/remainder instructions, and the whole `rv32i` run enters
`__mulsi3` only 4 times:

```text
$ grep -c '^pc=8000224c ' q2-rv32i.log
4
```

So the timed loop contains no division and calls no libgcc multiplication on
any iteration: hardware M removes almost no work from it. The difference of
3900 cycles (3 cycles per loop) comes from the compiler generating slightly
different code for the loop body when M is available, not from replacing
division calls.

The rv32im division counts are:

| PC | Instruction | Times executed |
|---|---|---:|
| `80001288` | `remu a5,a0,s3` | 19 |
| `800012a0` | `divu a0,a0,s3` | 19 |
| `80001bb0` | `divu a0,a7,a2` | 2 |
| `80001bc0` | `remu a7,a7,a2` | 2 |
| `80001bec` | `divu a1,a4,a2` | 2 |
| `80001bf8` | `remu a4,a4,a2` | 2 |
| other 12 division addresses | | 0 |

The rv32i build instead calls libgcc. `__umodsi3` at `0x800022c0` is entered
47 times; `__divsi3` and `__modsi3` are entered zero times.

For the same operands `63 % 10`, the rv32im log contains:

```text
pc=800012a8 inst=ff36f0e3 next=80001288 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
idle 34
pc=80001288 inst=033577b3 next=8000128c rd=15 val=00000003 mem=- csr=- trap=- halt=0 mip=-
```

The `remu` record itself occupies one cycle after the 34 idle cycles, so the
total request-to-retirement cost is **35 cycles**, not 34. In the rv32i log, the corresponding
libgcc call enters `__umodsi3` at line 663359 and the first record after the
return is line 663403:

```text
663403 - 663359 = 44 instructions
```

For this operand pair, the hardware divider is faster by 9 cycles:

```text
44 - 35 = 9 cycles
```

For the faster-libgcc example, the measured `1 % 10` result is:

```text
return address = 0x800013e4
returned_line = 647802
libgcc instructions for 1 % 10 = 647802 - 647786 = 16
```

The hardware comparison is therefore:

```text
hardware remu = 1 + 34 = 35 cycles
libgcc __umodsi3 = 16 instructions
35 - 16 = 19 cycles saved by libgcc
```

The result record has `val=1`, which is correct for `1 % 10`. This pair favors
libgcc because a small dividend has few significant bits; the software routine
can terminate with a short shift/subtract path, while the hardware
ordinary-divider path still pays its fixed 35-cycle request-to-retirement cost.


### Q3. One division under the microscope

The selected instruction is the second division from Q1:

`pc=0x80000da4`, which retires at cycle 8649.

The extraction commands and their output are:

```text
$ grep -m1 '^80000da4' ../build/q1/sw/mycpu/rv32im/qrcode.dis
80000da4:	031dcdb3          	div	s11,s11,a7
$ L=$(grep -n -m1 '^pc=80000da4 ' q1-div34.log | cut -d: -f1)
$ echo $L
8584
$ awk -v L="$L" 'NR<L && / rd=(27|17) /' q1-div34.log | tail -2
pc=80000c58 inst=41b78db3 next=80000c5c rd=27 val=00000022 mem=- csr=- trap=- halt=0 mip=-
pc=80000c94 inst=00412883 next=80000c98 rd=17 val=00000001 mem=r:803ffd34:4:00000001 csr=- trap=- halt=0 mip=-
$ sed -n "${L}p" q1-div34.log
pc=80000da4 inst=031dcdb3 next=80000da8 rd=27 val=00000022 mem=- csr=- trap=- halt=0 mip=-
```

Therefore the operands are `s11=0x22=34` and `a7=0x1=1`. The quotient is
34 and the remainder is zero.

The trace command is:

```text
make sim ELF=../build/q1/sw/mycpu/rv32im/qrcode.elf \
  SIM_ARGS="+trace=q3.fst +trace-start=8600"
```

The division begins when the PC is `0x80000da4` at 25489 ps. The request
handshake is `io_req_valid=1` and `io_req_ready=1`. At 25491 ps the divider
becomes busy, `io_req_ready` falls to zero, and the CPU holds the PC at
`0x80000da4` with `io_wen=0`.

The first two restoring-division steps are visible in the waveform:

| Rising-edge time | Quotient | Remainder | Explanation |
|---:|---:|---:|---|
| 25493 ps | `0x00000022` | `0x00000000` | Setup state; the dividend is loaded and no subtraction is needed. |
| 25495 ps | `0x00000044` | `0x00000000` | First shift; the brought-down bit leaves the partial remainder below 1. |
| 25497 ps | `0x00000088` | `0x00000000` | Second shift; the partial remainder is still zero. |

Because the divisor is 1, the final result is simply `34 / 1 = 34` with
remainder zero. The response appears at 25557--25559 ps:
`io_resp_valid=1` and `completes=1`; the next PC is `0x80000da8` at 25559 ps.
The total request-to-response interval is 68 ps, or 34 cycles.

#### Q3 completion experiment and first failing spec

For the separate Q3 experiment, the CPU-level expression was changed to
`completes = served`. This is not the Execute.scala 2.6 modification above:
it removes the CPU's execute-stage completion guard. Commands:

```text
sed -i 's/val completes = served && execute.io.done/val completes = served/' src/main/scala/mycpu/rv32im/CPU.scala
make test 2>&1 | tee ../build/report/t2/q3-completes.log
git checkout src/main/scala/mycpu/rv32im/CPU.scala
grep -n "FAILED \*\*\*" ../build/report/t2/q3-completes.log | head -5
```

Result: 20 of 70 tests failed. The first failure in the log (line 43) is:

```text
[info] - should show a division, its stall and the store of its result *** FAILED ***
[info]   4 was greater than or equal to 0, but -1 was not greater than 4 no division (T2ObsSpec.scala:83)
```

The failure is from `T2ObsSpec.scala:83`. If `completes` does not wait for the
execute-stage response, the waveform changes in four ways: `completes` is high
already in the issue cycle, because it no longer depends on `execute.io.done`;
`io_wen` writes the stale divider output
in that same cycle, the PC leaves `0x80000da4` immediately instead of holding
there for 34 cycles, and `io_busy=1` continues after the CPU has already
advanced. The observed failure is therefore the division stall/result-store
check in `T2ObsSpec`, not a failure of the divider's arithmetic result.
