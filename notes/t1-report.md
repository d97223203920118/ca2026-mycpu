# CA2026 Lab3 T1: Single-Cycle CPU

Student ID: Q36151419
Repository: https://github.com/d97223203920118/ca2026-mycpu

## 1. Test logs

All tests were run on the completed T1 single-cycle core.

### `make test`

```text
[info] Run completed in 4 minutes, 58 seconds.
[info] Total number of tests run: 60
[info] Suites: completed 14, aborted 0
[info] Tests: succeeded 60, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 299 s (0:04:59.0), completed Dec 20, 2026, 3:12:32 PM
```

### `make test-riscv-tests`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT= sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "singleCycle/testOnly mycpu.singlecycle.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition for project ca2026-mycpu-build from plugins.sbt...
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T1 core
[info] - should pass every rv32ui test of the bootcamp
[info]   + rv32ui: 40 of 40 passed
[info] Run completed in 15 seconds, 972 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 17 s, completed Dec 20, 2026, 3:17:20 PM
```

### `make test-riscv-tests MUTANT=sra`

This test is expected to fail. The mutant produces `rv32ui: 37 of 40 passed`;
the failing cases are `lui`, `sra`, and `srai`. For example, the mutant gives
`0x7ffff800` where the model expects the arithmetic-shift result `0xfffff800`.

```text
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T1 core
[info] - should pass every rv32ui test of the bootcamp (mutant sra: must fail) *** FAILED ***
[info]   List("lui: instruction 6 (cycle 7):
[info]     core:  80000018  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000018  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]       before it:
[info]         80000008  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]         8000000c  04709a63  bne ra, t2, 0x80000060
[info]         80000010  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]         80000014  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "sra: instruction 9 (cycle 10):
[info]     core:  80000024  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000024  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]       before it:
[info]         80000014  58771463  bne a4, t2, 0x8000059c
[info]         80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]         8000001c  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]         80000020  00100613  addi a2, zero, 1         a2 <- 0x00000001", "srai: instruction 7 (cycle 8):
[info]     core:  8000001c  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 8000001c  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]       before it:
[info]         8000000c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]         80000010  2a771463  bne a4, t2, 0x800002b8
[info]         80000014  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]         80000018  800006b7  lui a3, 0x80000          a3 <- 0x80000000") was not empty
[info]   lui: instruction 6 (cycle 7):
[info]     core:  80000018  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000018  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]       before it:
[info]         80000008  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]         8000000c  04709a63  bne ra, t2, 0x80000060
[info]         80000010  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]         80000014  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]   sra: instruction 9 (cycle 10):
[info]     core:  80000024  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000024  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]       before it:
[info]         80000014  58771463  bne a4, t2, 0x8000059c
[info]         80000018  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]         8000001c  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]         80000020  00100613  addi a2, zero, 1         a2 <- 0x00000001
[info]   srai: instruction 7 (cycle 8):
[info]     core:  8000001c  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 8000001c  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]       before it:
[info]         8000000c  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]         80000010  2a771463  bne a4, t2, 0x800002b8
[info]         80000014  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]         80000018  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:29)
[info]   + rv32ui: 37 of 40 passed
[info] Run completed in 15 seconds, 254 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] (singleCycle / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 16 s, completed Dec 20, 2026, 3:18:57 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

### `make test-programs`

```text
  VERILATE /home/used97223203/ca2026-mycpu/build/t1/Vsim
  CXXWARN  main.cpp elf.cpp obs.cpp uart.cpp vga.cpp phone.cpp
PASS add (exit 0, 1 lines, cycles=570 instret=570)
PASS lw (exit 0, 1 lines, cycles=355 instret=355)
PASS beq (exit 0, 1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, 6 lines, cycles=2554443 instret=2554443)
PASS quicksort (exit 0, 2 lines, cycles=31237 instret=31237)
PASS sb (exit 0, 11 lines, cycles=22097 instret=22097)
PASS strings (exit 0, 9 lines, cycles=33624 instret=33624)
PASS muldiv (exit 0, 31 lines, cycles=578296 instret=578296)
PASS jit (exit 42, 1 lines, cycles=932 instret=932)
PASS qrcode (exit 0, 132 lines, cycles=5569372 instret=5569372)
PASS dhrystone (exit 0, 17 lines, cycles=276699 instret=276699)
PASS duremark (exit 0, 7 lines, cycles=1940413 instret=1940413)
PASS quiz-arith (exit 0, 7 lines, cycles=6062420 instret=6062420)
PASS quiz-sine (exit 0, 5 lines, cycles=6335456 instret=6335456)
PASS quiz-nn (exit 0, 7 lines, cycles=5366566 instret=5366566)
PASS quiz-enc (exit 0, 11 lines, cycles=5850316 instret=5850316)
check-model (expected): PASS (16 programs, T1, rv32i)
```

### `make check-rv32emu`

```text
PASS add (exit 0, a0 0, 1 lines, cycles=570 instret=570)
PASS lw (exit 0, a0 0, 1 lines, cycles=355 instret=355)
PASS beq (exit 0, a0 0, 1 lines, cycles=211 instret=211)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2554443 instret=2554443)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=31237 instret=31237)
PASS sb (exit 0, a0 0, 11 lines, cycles=22097 instret=22097)
PASS strings (exit 0, a0 0, 9 lines, cycles=33624 instret=33624)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=578296 instret=578296)
PASS jit (exit 42, a0 42, 1 lines, cycles=932 instret=932)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=5569372 instret=5569372)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=276699 instret=276699)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1940413 instret=1940413)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=6062420 instret=6062420)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=6335456 instret=6335456)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=5366566 instret=5366566)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=5850316 instret=5850316)
check-model (rv32emu): PASS (16 programs, T1, rv32i)
```

### `make check-uart`

```text
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16734 instret=16734
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11791 instret=11791
check-model (uart): PASS
```

### `make cosim-programs`

```text
  RUN      fibonacci (+retire-log)
  RUN      quicksort (+retire-log)
  RUN      sb (+retire-log)
  RUN      strings (+retire-log)
  RUN      jit (+retire-log)
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS fibonacci: 2554443 records in 2554443 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quicksort: 31237 records in 31237 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS sb: 22097 records in 22097 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS strings: 33624 records in 33624 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS jit: 932 records in 932 cycles (0 without a record) agree with the golden model, exit 42
[info] PASS quiz-arith: 6062420 records in 6062420 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 6335456 records in 6335456 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 5366566 records in 5366566 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 5850316 records in 5850316 cycles (0 without a record) agree with the golden model, exit 0
```

## 2. Benchmark report

```text
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit
T1,single-cycle,rv32i,dhrystone,244583,244582,1.000,1163,DMIPS/MHz*1000,276699,276699,1.000,0
T1,single-cycle,rv32i,duremark,1909742,1909844,1.000,10472,DureMark/MHz*1000,1940413,1940413,1.000,0
T1,single-cycle,rv32i,qrcode-table-L,1071315,1071306,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-M,1061134,1061125,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-Q,1455952,1455943,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-table-H,1881639,1881630,1.000,-,-,5569372,5569372,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-L,1136205,1136196,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-M,1170105,1170096,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-Q,1576484,1576475,1.000,-,-,5951223,5951223,1.000,0
T1,single-cycle,rv32i,qrcode-bitwise-H,1972512,1972503,1.000,-,-,5951223,5951223,1.000,0
```

Key benchmark rows are:

| Benchmark | Cycles | Instret | CPI | Score |
|---|---:|---:|---:|---:|
| dhrystone | 244583 | 244582 | 1.000 | 1163 DMIPS/MHz*1000 |
| duremark | 1909742 | 1909844 | 1.000 | 10472 DureMark/MHz*1000 |

The single-cycle core has CPI 1.000. The one-count difference between the
Dhrystone cycle and instruction counters is explained in Q3 below.

## 3. Bootcamp patch

The bootcamp patch was generated with `make bootcamp-patch` and contains the
seven T1 files changed against base commit `1fdc4d1b0071`.

The seven files and their actual changes are:

| File | Change present in the patch |
|---|---|
| `Alu.scala` | add/subtract, signed/unsigned compare, shifts, and bitwise operations |
| `BranchUnit.scala` | six branch comparisons selected by `funct3` |
| `DecodeRows.scala` | `BGEU`, `SLTIU`, and `SRA` decode rows |
| `Forward.scala` | EX/MEM and MEM/WB forwarding with `x0` protection |
| `LoadExtend.scala` | byte/halfword extraction and signed/unsigned extension |
| `PipelineFlush.scala` | redirect and halt flush behavior |
| `UartTx.scala` | start/data/stop framing and bit shifting |

The complete patch content is included below, as required by the report:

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
index 70f5c12..817f93d 100644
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

### 4.1 Exercise 1.1/1.4: a `bnez` taken and not taken

The following is the relevant excerpt from `loops1400.log`. The excerpt omits
some records between the two shown loop iterations, so the explanation uses
the exact `next` field at each branch rather than inventing omitted cycles.

```text
pc=80000918 inst=001d0d13 next=8000091c rd=26 val=00000043 mem=- csr=- trap=- halt=0 mip=-
pc=8000091c inst=0ffd7d13 next=80000920 rd=26 val=00000043 mem=- csr=- trap=- halt=0 mip=-
pc=80000920 inst=03a4e863 next=80000950 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
pc=80000950 inst=fff90913 next=80000954 rd=18 val=00000001 mem=- csr=- trap=- halt=0 mip=-
pc=80000954 inst=f4091ae3 next=800008a8 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
pc=800008a8 inst=bf9ff0ef next=800004a0 rd=1 val=800008ac mem=- csr=- trap=- halt=0 mip=-
pc=800004a0 inst=04100693 next=800004a4 rd=13 val=00000041 mem=- csr=- trap=- halt=0 mip=-
pc=80000918 inst=001d0d13 next=8000091c rd=26 val=00000043 mem=- csr=- trap=- halt=0 mip=-
pc=8000091c inst=0ffd7d13 next=80000920 rd=26 val=00000043 mem=- csr=- trap=- halt=0 mip=-
pc=80000920 inst=03a4e863 next=80000950 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
pc=80000950 inst=fff90913 next=80000954 rd=18 val=00000000 mem=- csr=- trap=- halt=0 mip=-
pc=80000954 inst=f4091ae3 next=80000958 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
pc=80000958 inst=f60ff0ef next=800000b8 rd=1 val=8000095c mem=- csr=- trap=- halt=0 mip=-
pc=800000b8 inst=00c00593 next=800000bc rd=11 val=0000000c mem=- csr=- trap=- halt=0 mip=-
```

Cycle-by-cycle control flow in the shown records is:

1. `0x80000918` and `0x8000091c` execute sequentially and lead to `0x80000920`.
2. The instruction at `0x80000920` chooses `0x80000950`; the next record
   decrements the loop state and writes `1` to register `x18`.
3. At `0x80000954`, the `bnez` sees a nonzero value and is taken: its
   `next=0x800008a8`, not the fall-through `0x80000958`.
4. The `jal` at `0x800008a8` redirects to `0x800004a0` and writes the return
   address `0x800008ac` to `x1`. The following `addi` retires at
   `0x800004a0`; omitted records return to the loop at `0x80000918`.
5. The second pass reaches `0x80000950`, which writes `0` to `x18`.
6. The same `bnez` at `0x80000954` is now not taken: `next=0x80000958`, so
   control falls through instead of returning to `0x800008a8`.
7. The `jal` at `0x80000958` starts the exit path at `0x800000b8`, and the
   following `addi` advances to `0x800000bc`.

The important branch evidence is therefore the pair
`next=0x800008a8` (taken) versus `next=0x80000958` (not taken). The branch
instruction itself still retires in one cycle in both cases; only the next PC
changes.

### 4.2 Exercise 1.5: `sb` to an odd address

The relevant excerpt from `sb.log` is:

```text
pc=80000074 inst=01412c23 next=80000078 rd=0 val=00000000 mem=w:803fffe8:4:00000000 csr=- trap=- halt=0 mip=-
pc=80000078 inst=01512a23 next=8000007c rd=0 val=00000000 mem=w:803fffe4:4:00000000 csr=- trap=- halt=0 mip=-
pc=8000007c inst=f9200793 next=80000080 rd=15 val=ffffff92 mem=- csr=- trap=- halt=0 mip=-
pc=80000080 inst=00f480a3 next=80000084 rd=0 val=00000000 mem=w:8000232d:1:00000092 csr=- trap=- halt=0 mip=-
pc=80000084 inst=fa300793 next=80000088 rd=15 val=ffffffa3 mem=- csr=- trap=- halt=0 mip=-
```

The first two records are word stores to `0x803fffe8` and `0x803fffe4` in the
stack area near the original `__stack_top=0x80400000`. They are function-prologue
stores that save registers in the stack frame, not stores used to initialize
the data being tested. At `0x8000007c`, the CPU forms `0xffff_ff92`; the `sb` at `0x80000080` then
writes only its low byte, `0x92`, to address `0x8000232d`. That address is
odd, so its byte offset within the aligned word is `1`; the byte-enable/strobe
must select lane 1, not overwrite the other three bytes. The `:1:` in the
retire record records a one-byte access, and the data field is `00000092`.

The store retires with `next=0x80000084`, so it completes normally in one
cycle and the following instruction can execute. This demonstrates that byte
stores use the address offset to select the lane and do not require word
alignment.

## 5. Questions

Assigned parameters:

```text
T1.Q1.UART_DIVIDER=22
T1.Q2.RAM_BYTES=262144
T1.Q3.LOOPS=1400,800
```

### Q1. The UART as console

Assigned parameter: `UART_DIVIDER=22`.

Commands used for the two UART runs:

```text
make verilator UART_DIVIDER=22
make -C ../software strings CONSOLE_UART=1 BUILD=../build/uart
make sim UART_DIVIDER=22 ELF=../build/uart/sw/mycpu/rv32i/strings.elf \
  SIM_ARGS=+retire-log=q1-div22-retire.log

make verilator UART_DIVIDER=4
make sim UART_DIVIDER=4 ELF=../build/uart/sw/mycpu/rv32i/strings.elf \
  SIM_ARGS=+retire-log=q1-div4-retire.log
```

#### Prediction and measurements

The output contains 232 bytes. A UART frame has ten bits, so the frame time is
`10*divider` cycles. The SimCtrl implementation uses four instructions per
byte. The UART implementation uses two instructions in `platform_putchar`,
five instructions to enter `uart_putc`, seven instructions per polling pass,
and two instructions to write `TXDATA` and return.

Therefore the fixed UART path is 16 instructions per byte, or 12 more than
the four-instruction SimCtrl path. Each additional polling pass adds seven
instructions and the branch returns to `0x8000133c`.

| Run | Predicted cycles | Predicted instret | Measured cycles | Measured instret | STATUS-load records |
|---|---:|---:|---:|---:|---:|
| SimCtrl baseline | — | — | 33624 | 33624 | — |
| `UART_DIVIDER=22` | 75193 | 75193 | **68181** | **68181** | 4771 |
| `UART_DIVIDER=4` | 42185 | 42185 | **36639** | **36639** | 265 |

For divider 22, the measured result can be reconstructed from the retire log:

```text
outside the 232 output calls = 33624 - 232*4 = 32696
UART non-polling instructions = 232*(2+5+2) = 2088
polling instructions = 4771*7 = 33397
total = 32696 + 2088 + 33397 = 68181
```

The core does wait for the UART when `TX_READY` is false. `uart_putc` reads
`STATUS`, tests the `TX_READY` bit, and branches back to the status load until
the transmitter can accept another byte. The waiting time is therefore
represented by retired polling instructions, which explains why
`cycles == instret` in both UART runs.

The 75193 divider-22 prediction was a coarse interval estimate. Its hidden
assumption was that the SimCtrl byte-to-byte interval histogram was sufficient
to reconstruct the UART FIFO state and the overlap between CPU work and UART
transmission, using each interval independently. That is not reliable. For
example, the 16717-cycle interval in the baseline is much longer than the
220-cycle UART frame: the transmitter drains completely during that interval,
so that interval should contribute zero extra polling. A model that treats
each byte as a fresh 220-cycle blocking obligation would overestimate it; more
generally, the histogram alone does not preserve the FIFO state at every byte
boundary. The exact retire log has 4771 polling passes and gives 68181.

The 42185 divider-4 prediction made a different simplifying assumption: it
scaled the divider-22 waiting overhead linearly by `40/220`. That is also too
pessimistic, but not because most producer gaps exceed 40 cycles. The common
intervals are 8, 13, 14, and 18 cycles in the SimCtrl log; after adding
`K_fixed=12`, they become only 20--30 cycles. These short intervals can produce
bytes faster than a 40-cycle UART frame.

The missing part of the simple argument is the FIFO. The transmitter can hold
one active byte and the FIFO has eight entries, so the first nine bytes are
accepted without blocking. A short interval does not immediately create a
polling wait; it only increases the queued-byte count. Several short intervals
must occur in one burst before the nine available slots are exhausted, and a
long interval between bursts lets the UART drain the queue. The histogram by
itself does not show the maximum consecutive run, so it cannot justify the
claim that most gaps are longer than 40 cycles. The actual divider-4 retire log
is the evidence: 265 status-load passes means only `265-232=33` additional
polling passes. The measured count is therefore:

```text
32696 + 232*9 + 265*7 = 36639
```

If a program writes `TXDATA` without first checking `STATUS`, a full FIFO can
hold the memory request until a slot becomes available. Those waiting cycles
do not retire new instructions, so such a run would show `cycles > instret`.
This is the behavior covered by the hold/response semantics in Exercises 1.6
and 1.7. The current `uart_putc` polling loop normally keeps a FIFO slot
available before issuing `TXDATA`, so the divider runs themselves mainly test
the polling path rather than the full-FIFO hold path.

#### Second-divider prediction from the first measurement

The fixed CPU work is:

```text
C_cpu = 33624 + 232*12 = 36408 cycles
```

Using the divider-22 measurement, the divider-dependent part is
`68181-36408=31773` cycles. Scaling that part by the frame-time ratio gives
the divider-4 prediction:

```text
W4 = 31773*(40/220) ~= 5777
C4 = 36408 + 5777 ~= 42185
```

Because the waiting is implemented by polling, the predicted `instret` is also
approximately 42185. The actual divider-4 measurement is 36639 for both
counters, so the prediction error is caused by the invalid linear-scaling
assumption and by the FIFO/CPU overlap described above.

### Q2. A smaller RAM

Assigned parameter: `RAM_BYTES=262144`.

Commands used:

```text
make verilator RAM_BYTES=262144
make sim RAM_BYTES=262144 \
  ELF=../build/sw/mycpu/rv32i/quicksort.elf \
  SIM_ARGS=+retire-log=q2.log
```

With `RAM_BYTES=262144`, RAM occupies:

```text
0x80000000 .. 0x8003ffff
```

The original linker script still defines:

```ld
__stack_top = ORIGIN(RAM) + LENGTH(RAM) = 0x80400000
```

The first stack-relative store in `main` is:

```text
0x80000190: addi sp,sp,-32
0x80000194: sw s1,20(sp)
```

After the `addi`, `sp=0x803fffe0`, so the store address is
`0x803fffe0+20=0x803ffff4`. This address is outside the 256 KiB RAM range.
The `.bss` symbols are much lower:

```text
__bss_start = 0x8000222c
__bss_end   = 0x80002550
_end        = 0x80002550
__stack_top = 0x80400000
```

Thus the first invalid access is the stack store, not the `.bss` clear or
`platform_init`.

The measured end of `q2.log` is:

```text
pc=80000194 inst=00912a23 next=80000194 rd=0 val=00000000 mem=- csr=- trap=- halt=5 mip=-
idle 1
end cycles=820 instret=819 halt=5
```

`HaltCause.BadAddress` is 5, and `sim/main.cpp` returns `64+cause`, so the
simulator exits with code 69. The faulting store takes a cycle to detect the
bad response but does not retire; the final `idle 1` accounts for the extra
cycle in `cycles=820` versus `instret=819`.

The fault path is:

1. `DataBus` sees an address outside RAM and all MMIO windows and returns an
   error response.
2. `MemoryAccess` reports the response as a memory fault.
3. `CPU` maps the fault to `HaltCause.BadAddress=5`.
4. The simulator returns `64+5=69`.

The smallest scoped fix is a quicksort-only linker-script copy with:

```ld
__stack_top = 0x80040000;
```

The shared linker script and `software/Makefile` remain unchanged. With the
new stack symbol, `__heap_end=0x80030000` and the linker assertion holds because
`_end=0x80002550 <= 0x80030000`. The corrected run completes:

```text
n=200 min=-8376441 max=8366059
sorted=1 checksum=0xbbb77bac
cycles=31237 instret=31237
```

The cycle count is unchanged because changing the stack address changes the
layout, not the instruction sequence or the number of loop iterations.

### Q3. Counting loops

Assigned parameters: `LOOPS=1400` and `LOOPS=800`.

Commands used:

```text
make -C ../software dhrystone LOOPS=1400 BUILD=../build/loops1400
make sim ELF=../build/loops1400/sw/mycpu/rv32i/dhrystone.elf \
  SIM_ARGS=+retire-log=loops1400.log
make -C ../software dhrystone LOOPS=800 BUILD=../build/loops800
make sim ELF=../build/loops800/sw/mycpu/rv32i/dhrystone.elf
```

The timed Dhrystone region has a fixed per-loop cost, so use
`C(L)=F+L*P`. The default 500-loop run reports 244583 cycles and
`perf: cycles/loop 489`, giving:

```text
P = 489 cycles/loop
F = 244583 - 500*489 = 83 cycles
```

The predictions and measurements are:

| LOOPS | Predicted `perf: cycles` | Measured | Predicted `perf: instret` | Measured | `perf: cycles/loop` |
|---:|---:|---:|---:|---:|---:|
| 1400 | 684683 | **684683** | 684682 | **684682** | 489 |
| 800 | 391283 | **391283** | 391282 | **391282** | 489 |

The two runs independently give:

```text
cycles per loop = (684683-391283)/(1400-800) = 489
cycles outside the loop = 684683 - 1400*489 = 83
```

The slope agrees exactly with the printed `perf: cycles/loop` value, so the
loop model is consistent with the measurements.

The counters are read from:

```text
CYCLE_LO   = 0x10001008
INSTRET_LO = 0x10001010
```

The `LO` values in the 1400-loop retire log are:

| | Cycle in log | Register | Value |
|---|---:|---|---:|
| start | 11053 | `CYCLE_LO` | `0x00002b2b` |
| start | 11093 | `INSTRET_LO` | `0x00002b53` |
| end | 695736 | `CYCLE_LO` | `0x000a9db6` |
| end | 695775 | `INSTRET_LO` | `0x000a9ddd` |

Therefore:

```text
0xa9db6 - 0x2b2b = 684683 cycles
0xa9ddd - 0x2b53 = 684682 instret
```

The retire-log records between the two `LO` reads are 40 at the start and 39 at
the end:

```text
start: 11093 - 11053 = 40 records
end:   695775 - 695736 = 39 records
```

This directly explains the one-count difference. Let `C_s` and `C_e` be the
two `CYCLE_LO` samples and `I_s` and `I_e` the two `INSTRET_LO` samples. Then:

```text
(C_e-C_s) - (I_e-I_s)
  = (C_e-I_e) + (I_s-C_s)
  = -39 + 40
  = 1
```

The start-side sequence contains one extra ordinary instruction,
`lui s5,0x80003`, between the `CYCLE_LO` and `INSTRET_LO` reads; the end-side
sequence does not contain that extra `lui`, which is why the two distances are
40 and 39. The `lui` sets `s5` to `0x80003000`, preparing the upper address of a
program data/global object used by the following Dhrystone code. It is not a
stall or a counter operation. The one-count difference is therefore a fixed
endpoint sampling offset, not a per-loop penalty.
