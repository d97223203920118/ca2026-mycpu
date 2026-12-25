# CA2026 Lab3 T3: CSRs and Traps

Student ID: Q36151419
Repository: https://github.com/d97223203920118/ca2026-mycpu

## 1. Test logs

### `make test` (summary lines)

```text
[info] Run completed in 6 minutes, 55 seconds.
[info] Total number of tests run: 141
[info] Suites: completed 20, aborted 0
[info] Tests: succeeded 141, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 417 s (0:06:57.0), completed Dec 21, 2026, 10:02:41 AM
```

### `make test-riscv-tests`
```text
cd /home/used97223203/ca2026-mycpu && MUTANT= sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 19 seconds, 65 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 1, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 22 s, completed Dec 21, 2026, 10:06:39 AM
```
### `make test-riscv-tests MUTANT=sra` (must fail)
```text
cd /home/used97223203/ca2026-mycpu && MUTANT=sra sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant sra: must fail) *** FAILED ***
[info]   List("rv32ui-lui: instruction 10 (cycle 11):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "rv32ui-sra: instruction 13 (cycle 14):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001", "rv32ui-srai: instruction 11 (cycle 12):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000") was not empty
[info]   rv32ui-lui: instruction 10 (cycle 11):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000
[info]   rv32ui-sra: instruction 13 (cycle 14):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001
[info]   rv32ui-srai: instruction 11 (cycle 12):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 17 seconds, 729 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 19 s, completed Dec 21, 2026, 10:07:11 AM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```
### `make test-riscv-tests MUTANT=no-sign-fix` (must fail)
```text
cd /home/used97223203/ca2026-mycpu && MUTANT=no-sign-fix sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-sign-fix: must fail) *** FAILED ***
[info]   List("rv32um-div: instruction 13 (cycle 82):
[info]     core:  80000050  02c5c733  div a4, a1, a2           a4 <- 0x00000003
[info]     model: 80000050  02c5c733  div a4, a1, a2           a4 <- 0xfffffffd
[info]     fields that differ:
[info]       rdValue: core 0x00000003, model 0xfffffffd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006", "rv32um-rem: instruction 13 (cycle 82):
[info]     core:  80000050  02c5e733  rem a4, a1, a2           a4 <- 0x00000002
[info]     model: 80000050  02c5e733  rem a4, a1, a2           a4 <- 0xfffffffe
[info]     fields that differ:
[info]       rdValue: core 0x00000002, model 0xfffffffe
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006") was not empty
[info]   rv32um-div: instruction 13 (cycle 82):
[info]     core:  80000050  02c5c733  div a4, a1, a2           a4 <- 0x00000003
[info]     model: 80000050  02c5c733  div a4, a1, a2           a4 <- 0xfffffffd
[info]     fields that differ:
[info]       rdValue: core 0x00000003, model 0xfffffffd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006
[info]   rv32um-rem: instruction 13 (cycle 82):
[info]     core:  80000050  02c5e733  rem a4, a1, a2           a4 <- 0x00000002
[info]     model: 80000050  02c5e733  rem a4, a1, a2           a4 <- 0xfffffffe
[info]     fields that differ:
[info]       rdValue: core 0x00000002, model 0xfffffffe
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  0c771463  bne a4, t2, 0x80000108
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  fec00593  addi a1, zero, -20       a1 <- 0xffffffec
[info]       8000004c  00600613  addi a2, zero, 6         a2 <- 0x00000006 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 6 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 18 seconds, 132 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 19 s, completed Dec 21, 2026, 10:07:35 AM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```
### `make test-riscv-tests MUTANT=mtip-bit5` (must fail)
```text
cd /home/used97223203/ca2026-mycpu && MUTANT=mtip-bit5 sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mtip-bit5: must fail) *** FAILED ***
[info]   List("t3mi-mtip: instruction 54 (cycle 55):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e0
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038", "t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records)") was not empty
[info]   t3mi-mtip: instruction 54 (cycle 55):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e0
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038
[info]   t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records) (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 1 minute, 6 seconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 68 s (0:01:08.0), completed Dec 21, 2026, 10:08:46 AM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```
### `make test-riscv-tests MUTANT=mret-no-mpie` (must fail)
```text
cd /home/used97223203/ca2026-mycpu && MUTANT=mret-no-mpie sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "csrTrap/testOnly mycpu.csrtrap.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The T3 core
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mret-no-mpie: must fail) *** FAILED ***
[info]   List("t3mi-mret: instruction 18 (cycle 19):
[info]     core:  80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001800
[info]     model: 80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001880
[info]     fields that differ:
[info]       rdValue: core 0x00001800, model 0x00001880
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  000022b7  lui t0, 0x2              t0 <- 0x00002000
[info]       80000018  80028293  addi t0, t0, -2048       t0 <- 0x00001800
[info]       8000001c  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000020  045a9a63  bne s5, t0, 0x80000074", "t3mi-vectored: instruction 30 (cycle 31):
[info]     core:  80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001808
[info]     model: 80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001888
[info]     fields that differ:
[info]       csr.wdata: core 0x00001808, model 0x00001888
[info]     the model had mstatus 0x1880, mie 0x008 and (sampled) mip 0x008
[info]     before it:
[info]       80000044  00100313  addi t1, zero, 1         t1 <- 0x00000001
[info]       80000048  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000004c  00800293  addi t0, zero, 8         t0 <- 0x00000008
[info]       80000050  30429073  csrrw zero, mie, t0      mie <- 0x00000008") was not empty
[info]   t3mi-mret: instruction 18 (cycle 19):
[info]     core:  80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001800
[info]     model: 80000024  300025f3  csrrs a1, mstatus, zero  a1 <- 0x00001880
[info]     fields that differ:
[info]       rdValue: core 0x00001800, model 0x00001880
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  000022b7  lui t0, 0x2              t0 <- 0x00002000
[info]       80000018  80028293  addi t0, t0, -2048       t0 <- 0x00001800
[info]       8000001c  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000020  045a9a63  bne s5, t0, 0x80000074
[info]   t3mi-vectored: instruction 30 (cycle 31):
[info]     core:  80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001808
[info]     model: 80000054  30046073  csrrsi zero, mstatus, 8  mstatus <- 0x00001888
[info]     fields that differ:
[info]       csr.wdata: core 0x00001808, model 0x00001888
[info]     the model had mstatus 0x1880, mie 0x008 and (sampled) mip 0x008
[info]     before it:
[info]       80000044  00100313  addi t1, zero, 1         t1 <- 0x00000001
[info]       80000048  0062a023  sw t1, 0(t0)             mem[0x02000000] <- 0x1 (4 bytes)
[info]       8000004c  00800293  addi t0, zero, 8         t0 <- 0x00000008
[info]       80000050  30429073  csrrw zero, mie, t0      mie <- 0x00000008 (RiscvTestsSpec.scala:38)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 19 seconds, 920 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.csrtrap.RiscvTestsSpec
[error] (csrTrap / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 21 s, completed Dec 21, 2026, 10:09:11 AM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```
### `make test-programs`
```text
  TOPGEN   csrTrap/runMain mycpu.csrtrap.Emit /home/used97223203/ca2026-mycpu/build/t3/gen uartDivider=16 divLatency=34 tickDivisor=1
  VERILATE /home/used97223203/ca2026-mycpu/build/t3/Vsim
  CXXWARN  main.cpp elf.cpp obs.cpp uart.cpp vga.cpp phone.cpp
PASS add (exit 0, 1 lines, cycles=573 instret=573)
PASS lw (exit 0, 1 lines, cycles=358 instret=358)
PASS beq (exit 0, 1 lines, cycles=214 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=2552643 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=26153 instret=25609)
PASS sb (exit 0, 11 lines, cycles=14664 instret=10040)
PASS strings (exit 0, 9 lines, cycles=13605 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=176923 instret=92357)
PASS jit (exit 42, 1 lines, cycles=795 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=3722192 instret=3215286)
PASS dhrystone (exit 0, 17 lines, cycles=276147 instret=272951)
PASS duremark (exit 0, 7 lines, cycles=945691 instret=940863)
PASS ecall (exit 0, 8 lines, cycles=4889 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=35528 instret=31550)
PASS perf (exit 0, 4 lines, cycles=17028 instret=12846)
PASS quiz-arith (exit 0, 7 lines, cycles=3567201 instret=3287177)
PASS quiz-sine (exit 0, 5 lines, cycles=4574088 instret=4570960)
PASS quiz-nn (exit 0, 7 lines, cycles=3529415 instret=3521391)
PASS quiz-enc (exit 0, 11 lines, cycles=4408808 instret=4405068)
check-model (expected): PASS (19 programs, T3, rv32im_zicsr)
```
### `make check-rv32emu`
```text
PASS add (exit 0, a0 0, 1 lines, cycles=573 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=358 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=214 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2552643 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=26153 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=14664 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=13605 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=176923 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=795 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=3722192 instret=3215286)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=276147 instret=272951)
PASS duremark (exit 0, a0 0, 7 lines, cycles=945691 instret=940863)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=3567201 instret=3287177)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=4574088 instret=4570960)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=3529415 instret=3521391)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=4408808 instret=4405068)
check-model (rv32emu): PASS (16 programs, T3, rv32im_zicsr)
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
  RUN      ecall (+retire-log)
  RUN      perf (+retire-log)
  RUN      irqtrap (+retire-log)
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS quicksort: 25609 records in 26153 cycles (544 without a record) agree with the golden model, exit 0
[info] PASS sb: 10040 records in 14664 cycles (4624 without a record) agree with the golden model, exit 0
[info] PASS strings: 8573 records in 13605 cycles (5032 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92357 records in 176923 cycles (84566 without a record) agree with the golden model, exit 0
[info] PASS qrcode: 3215286 records in 3722192 cycles (506906 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 272951 records in 276147 cycles (3196 without a record) agree with the golden model, exit 0
[info] PASS duremark: 940863 records in 945691 cycles (4828 without a record) agree with the golden model, exit 0
[info] PASS ecall: 4753 records in 4889 cycles (136 without a record) agree with the golden model, exit 0
[info] PASS perf: 12846 records in 17028 cycles (4182 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 31558 records in 35528 cycles (3970 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 3287177 records in 3567201 cycles (280024 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 4570960 records in 4574088 cycles (3128 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 3521391 records in 3529415 cycles (8024 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4405068 records in 4408808 cycles (3740 without a record) agree with the golden model, exit 0
  RUN      fibonacci (+retire-log)
  RUN      jit (+retire-log)
[info] PASS fibonacci: 2552643 records in 2552643 cycles (0 without a record) agree with the golden model, exit 0
[info] PASS jit: 795 records in 795 cycles (0 without a record) agree with the golden model, exit 42
```

### `make check-uart`

```text
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16734 instret=16598
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11771 instret=11635
check-model (uart): PASS
```

## 2. ACT4 summary

`build/act4/run/mycpu-t3/summary.log` from `make act4`:

```text
priv/ExceptionsSm/ExceptionsSm-00.log                     RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_m-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_m-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_s-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_s-00.S"
priv/ExceptionsSm/ExceptionsSm_medeleg_u-00.log           RVCP-SUMMARY: TEST PASSED - Test File "ExceptionsSm_medeleg_u-00.S"
priv/InterruptsSm/InterruptsSm_enable_M-00.log            RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_enable_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mideleg_M-00.log  RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mideleg_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mie_M-00.log      RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mie_M-00.S"
priv/InterruptsSm/InterruptsSm_priority_mip_M-00.log      RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_priority_mip_M-00.S"
priv/InterruptsSm/InterruptsSm_trigger_M-00.log           RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_trigger_M-00.S"
priv/InterruptsSm/InterruptsSm_wfi_M-00.log               RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_wfi_M-00.S"
priv/InterruptsSm/InterruptsSm_write_stip_sstc-00.log     RVCP-SUMMARY: TEST PASSED - Test File "InterruptsSm_write_stip_sstc-00.S"
priv/Sm/Sm_Zicntr-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_Zicntr-00.S"
priv/Sm/Sm_csr_insufficient_priv-00.log                   RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_insufficient_priv-00.S"
priv/Sm/Sm_csr_ro-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_ro-00.S"
priv/Sm/Sm_csr_ro-01.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_csr_ro-01.S"
priv/Sm/Sm_inst-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_inst-00.S"
priv/Sm/Sm_mcause-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcause-00.S"
priv/Sm/Sm_mcsr_access-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_access-00.S"
priv/Sm/Sm_mcsr_addr-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_addr-00.S"
priv/Sm/Sm_mcsr_cntr-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_cntr-00.S"
priv/Sm/Sm_mcsr_walk-00.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-00.S"
priv/Sm/Sm_mcsr_walk-01.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-01.S"
priv/Sm/Sm_mcsr_walk-02.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-02.S"
priv/Sm/Sm_mcsr_walk-03.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-03.S"
priv/Sm/Sm_mcsr_walk-04.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-04.S"
priv/Sm/Sm_mcsr_walk-05.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-05.S"
priv/Sm/Sm_mcsr_walk-06.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-06.S"
priv/Sm/Sm_mcsr_walk-07.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-07.S"
priv/Sm/Sm_mcsr_walk-08.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-08.S"
priv/Sm/Sm_mcsr_walk-09.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-09.S"
priv/Sm/Sm_mcsr_walk-10.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-10.S"
priv/Sm/Sm_mcsr_walk-11.log                               RVCP-SUMMARY: TEST PASSED - Test File "Sm_mcsr_walk-11.S"
priv/Sm/Sm_misa-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_misa-00.S"
priv/Sm/Sm_mstatus_sd-00.log                              RVCP-SUMMARY: TEST PASSED - Test File "Sm_mstatus_sd-00.S"
priv/Sm/Sm_satp_from_m-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_satp_from_m-00.S"
priv/Sm/Sm_satp_from_s-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_satp_from_s-00.S"
priv/Sm/Sm_scsr_from_m-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Sm_scsr_from_m-00.S"
priv/Sm/Sm_shadow-00.log                                  RVCP-SUMMARY: TEST PASSED - Test File "Sm_shadow-00.S"
priv/Sm/Sm_xret-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "Sm_xret-00.S"
rv32i/I/I-add-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-add-00.S"
rv32i/I/I-addi-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-addi-00.S"
rv32i/I/I-and-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-and-00.S"
rv32i/I/I-andi-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-andi-00.S"
rv32i/I/I-auipc-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-auipc-00.S"
rv32i/I/I-beq-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-beq-00.S"
rv32i/I/I-bge-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-bge-00.S"
rv32i/I/I-bgeu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-bgeu-00.S"
rv32i/I/I-blt-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-blt-00.S"
rv32i/I/I-bltu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-bltu-00.S"
rv32i/I/I-bne-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-bne-00.S"
rv32i/I/I-fence-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-fence-00.S"
rv32i/I/I-jal-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-jal-00.S"
rv32i/I/I-jalr-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-jalr-00.S"
rv32i/I/I-lb-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lb-00.S"
rv32i/I/I-lbu-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lbu-00.S"
rv32i/I/I-lh-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lh-00.S"
rv32i/I/I-lhu-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lhu-00.S"
rv32i/I/I-lui-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-lui-00.S"
rv32i/I/I-lw-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-lw-00.S"
rv32i/I/I-nop-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-nop-00.S"
rv32i/I/I-or-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-or-00.S"
rv32i/I/I-ori-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-ori-00.S"
rv32i/I/I-sb-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sb-00.S"
rv32i/I/I-sh-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sh-00.S"
rv32i/I/I-sll-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sll-00.S"
rv32i/I/I-slli-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-slli-00.S"
rv32i/I/I-slt-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-slt-00.S"
rv32i/I/I-slti-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-slti-00.S"
rv32i/I/I-sltiu-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "I-sltiu-00.S"
rv32i/I/I-sltu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-sltu-00.S"
rv32i/I/I-sra-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sra-00.S"
rv32i/I/I-srai-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-srai-00.S"
rv32i/I/I-srl-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-srl-00.S"
rv32i/I/I-srli-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-srli-00.S"
rv32i/I/I-sub-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-sub-00.S"
rv32i/I/I-sw-00.log                                       RVCP-SUMMARY: TEST PASSED - Test File "I-sw-00.S"
rv32i/I/I-xor-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "I-xor-00.S"
rv32i/I/I-xori-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "I-xori-00.S"
rv32i/M/M-div-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-div-00.S"
rv32i/M/M-divu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-divu-00.S"
rv32i/M/M-mul-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-mul-00.S"
rv32i/M/M-mulh-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-mulh-00.S"
rv32i/M/M-mulhsu-00.log                                   RVCP-SUMMARY: TEST PASSED - Test File "M-mulhsu-00.S"
rv32i/M/M-mulhu-00.log                                    RVCP-SUMMARY: TEST PASSED - Test File "M-mulhu-00.S"
rv32i/M/M-rem-00.log                                      RVCP-SUMMARY: TEST PASSED - Test File "M-rem-00.S"
rv32i/M/M-remu-00.log                                     RVCP-SUMMARY: TEST PASSED - Test File "M-remu-00.S"
rv32i/Zicntr/Zicntr-csrrc-00.log                          RVCP-SUMMARY: TEST PASSED - Test File "Zicntr-csrrc-00.S"
rv32i/Zicntr/Zicntr-csrrs-00.log                          RVCP-SUMMARY: TEST PASSED - Test File "Zicntr-csrrs-00.S"
rv32i/Zicsr/Zicsr-csrrc-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrc-00.S"
rv32i/Zicsr/Zicsr-csrrci-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrci-00.S"
rv32i/Zicsr/Zicsr-csrrs-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrs-00.S"
rv32i/Zicsr/Zicsr-csrrsi-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrsi-00.S"
rv32i/Zicsr/Zicsr-csrrw-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrw-00.S"
rv32i/Zicsr/Zicsr-csrrwi-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zicsr-csrrwi-00.S"
rv32i/Zifencei/Zifencei-fence.i-00.log                    RVCP-SUMMARY: TEST PASSED - Test File "Zifencei-fence.i-00.S"
rv32i/Zihpm/Zihpm-csrrc-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zihpm-csrrc-00.S"
rv32i/Zihpm/Zihpm-csrrs-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zihpm-csrrs-00.S"
rv32i/Zmmul/Zmmul-mul-00.log                              RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mul-00.S"
rv32i/Zmmul/Zmmul-mulh-00.log                             RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulh-00.S"
rv32i/Zmmul/Zmmul-mulhsu-00.log                           RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulhsu-00.S"
rv32i/Zmmul/Zmmul-mulhu-00.log                            RVCP-SUMMARY: TEST PASSED - Test File "Zmmul-mulhu-00.S"
```

## 3. Benchmark report

`build/bench/t3.csv` from `make bench`:

```text
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit,hpm_cycles,hpm_instret,hpm1,hpm2,hpm3,hpm4,hpm5,hpm6,hpm7,hpm8
T3,div34,rv32i_zicsr,dhrystone,244521,244520,1.000,1163,DMIPS/MHz*1000,282004,282004,1.000,0,244541,244541,0,43509,0,0,0,0,0,0
T3,div34,rv32i_zicsr,duremark,1909733,1909832,1.000,10472,DureMark/MHz*1000,1946880,1946880,1.000,0,1909846,1909846,0,396716,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-table-L,1071313,1071305,1.000,-,-,5594280,5594280,1.000,0,1071321,1071321,0,194121,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-table-M,1061132,1061124,1.000,-,-,5594280,5594280,1.000,0,1061140,1061140,0,189879,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-table-Q,1455950,1455942,1.000,-,-,5594280,5594280,1.000,0,1455958,1455958,0,266083,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-table-H,1881637,1881629,1.000,-,-,5594280,5594280,1.000,0,1881645,1881645,0,348306,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-bitwise-L,1136203,1136195,1.000,-,-,5976211,5976211,1.000,0,1136211,1136211,0,204077,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-bitwise-M,1170103,1170095,1.000,-,-,5976211,5976211,1.000,0,1170111,1170111,0,206324,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-bitwise-Q,1576482,1576474,1.000,-,-,5976211,5976211,1.000,0,1576490,1576490,0,284323,0,0,0,0,0,0
T3,div34,rv32i_zicsr,qrcode-bitwise-H,1972510,1972502,1.000,-,-,5976211,5976211,1.000,0,1972518,1972518,0,361340,0,0,0,0,0,0
T3,div34,rv32im_zicsr,dhrystone,243021,243020,1.000,1170,DMIPS/MHz*1000,276147,272951,1.012,0,243041,243041,0,43509,0,0,0,0,0,0
T3,div34,rv32im_zicsr,duremark,921034,921133,1.000,21714,DureMark/MHz*1000,945691,940863,1.005,0,921147,921147,0,142033,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-table-L,722304,630122,1.146,-,-,3722192,3215286,1.158,0,722312,630138,92174,83410,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-table-M,730272,637716,1.145,-,-,3722192,3215286,1.158,0,730280,637732,92548,83770,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-table-Q,959318,825486,1.162,-,-,3722192,3215286,1.158,0,959326,825502,133824,108706,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-table-H,1200142,1023198,1.173,-,-,3722192,3215286,1.158,0,1200150,1023214,176936,134044,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-bitwise-L,787185,695003,1.133,-,-,4104258,3597148,1.141,0,787193,695019,92174,93366,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-bitwise-M,839234,746678,1.124,-,-,4104258,3597148,1.141,0,839242,746694,92548,100215,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-bitwise-Q,1079845,946013,1.141,-,-,4104258,3597148,1.141,0,1079853,946029,133824,126946,0,0,0,0,0,0
T3,div34,rv32im_zicsr,qrcode-bitwise-H,1291019,1114075,1.159,-,-,4104258,3597148,1.141,0,1291027,1114091,176936,147078,0,0,0,0,0,0
T3,div66,rv32im_zicsr,dhrystone,243021,243020,1.000,1170,DMIPS/MHz*1000,279155,272951,1.023,0,243041,243041,0,43509,0,0,0,0,0,0
T3,div66,rv32im_zicsr,duremark,921034,921133,1.000,21714,DureMark/MHz*1000,950235,940863,1.010,0,921147,921147,0,142033,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-table-L,809056,630122,1.284,-,-,4199896,3215374,1.306,0,809064,630138,178926,83410,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-table-M,817376,637716,1.282,-,-,4199896,3215374,1.306,0,817384,637732,179652,83770,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-table-Q,1085270,825486,1.315,-,-,4199896,3215374,1.306,0,1085278,825502,259776,108706,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-table-H,1366670,1023198,1.336,-,-,4199896,3215374,1.306,0,1366678,1023214,343464,134044,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-bitwise-L,873937,695003,1.257,-,-,4581846,3597192,1.274,0,873945,695019,178926,93366,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-bitwise-M,926338,746678,1.241,-,-,4581846,3597192,1.274,0,926346,746694,179652,100215,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-bitwise-Q,1205797,946013,1.275,-,-,4581846,3597192,1.274,0,1205805,946029,259776,126946,0,0,0,0,0,0
T3,div66,rv32im_zicsr,qrcode-bitwise-H,1457547,1114075,1.308,-,-,4581846,3597192,1.274,0,1457555,1114091,343464,147078,0,0,0,0,0,0
```

## 4. Bootcamp patch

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

## 5. Two exercises explained

### 5.1 Exercise 3.9: a timer interrupt that lands on a division

`q1timer.log` (Q1 run), first interrupt; each line is prefixed with its cycle (a record counts
1 cycle, `idle N` counts N):

```text
1524: pc=80000238 inst=00d585b3 next=8000023c rd=11 val=40c9a5aa mem=- csr=- trap=- halt=0 mip=-
1525: pc=8000023c inst=011787b3 next=80000240 rd=15 val=cc78abde mem=- csr=- trap=- halt=0 mip=-
1554: idle 29
1555: pc=80000240 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
1556: pc=80000044 inst=fc010113 next=80000048 rd=2 val=803fffb0 mem=- csr=- trap=- halt=0 mip=00000080
1557: pc=80000048 inst=00112023 next=8000004c rd=0 val=00000000 mem=w:803fffb0:4:8000003c csr=- trap=- halt=0 mip=00000080
1558: pc=8000004c inst=00512223 next=80000050 rd=0 val=00000000 mem=w:803fffb4:4:800020b4 csr=- trap=- halt=0 mip=00000080
1559: pc=80000050 inst=00612423 next=80000054 rd=0 val=00000000 mem=w:803fffb8:4:800020b4 csr=- trap=- halt=0 mip=00000080
1560: pc=80000054 inst=00712623 next=80000058 rd=0 val=00000000 mem=w:803fffbc:4:00000000 csr=- trap=- halt=0 mip=00000080
1561: pc=80000058 inst=00a12823 next=8000005c rd=0 val=00000000 mem=w:803fffc0:4:00000bbb csr=- trap=- halt=0 mip=00000080
1562: pc=8000005c inst=00b12a23 next=80000060 rd=0 val=00000000 mem=w:803fffc4:4:40c9a5aa csr=- trap=- halt=0 mip=00000080
1563: pc=80000060 inst=00c12c23 next=80000064 rd=0 val=00000000 mem=w:803fffc8:4:0027b68f csr=- trap=- halt=0 mip=00000080
1564: pc=80000064 inst=00d12e23 next=80000068 rd=0 val=00000000 mem=w:803fffcc:4:0000000a csr=- trap=- halt=0 mip=00000080
1565: pc=80000068 inst=02e12023 next=8000006c rd=0 val=00000000 mem=w:803fffd0:4:00000023 csr=- trap=- halt=0 mip=00000080
1566: pc=8000006c inst=02f12223 next=80000070 rd=0 val=00000000 mem=w:803fffd4:4:cc78abde csr=- trap=- halt=0 mip=00000080
1567: pc=80000070 inst=03012423 next=80000074 rd=0 val=00000000 mem=w:803fffd8:4:41c64e6d csr=- trap=- halt=0 mip=00000080
1568: pc=80000074 inst=03112623 next=80000078 rd=0 val=00000000 mem=w:803fffdc:4:00003039 csr=- trap=- halt=0 mip=00000080
1569: pc=80000078 inst=03c12823 next=8000007c rd=0 val=00000000 mem=w:803fffe0:4:00000000 csr=- trap=- halt=0 mip=00000080
1570: pc=8000007c inst=03d12a23 next=80000080 rd=0 val=00000000 mem=w:803fffe4:4:00000000 csr=- trap=- halt=0 mip=00000080
1571: pc=80000080 inst=03e12c23 next=80000084 rd=0 val=00000000 mem=w:803fffe8:4:00000000 csr=- trap=- halt=0 mip=00000080
1572: pc=80000084 inst=03f12e23 next=80000088 rd=0 val=00000000 mem=w:803fffec:4:00000000 csr=- trap=- halt=0 mip=00000080
1573: pc=80000088 inst=04c000ef next=800000d4 rd=1 val=8000008c mem=- csr=- trap=- halt=0 mip=00000080
1574: pc=800000d4 inst=34202773 next=800000d8 rd=14 val=80000007 mem=- csr=- trap=- halt=0 mip=00000080
1575: pc=800000d8 inst=800007b7 next=800000dc rd=15 val=80000000 mem=- csr=- trap=- halt=0 mip=00000080
1576: pc=800000dc inst=00778793 next=800000e0 rd=15 val=80000007 mem=- csr=- trap=- halt=0 mip=00000080
1577: pc=800000e0 inst=00f70e63 next=800000fc rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=00000080
1578: pc=800000fc inst=8141a703 next=80000100 rd=14 val=00000000 mem=r:800020ac:4:00000000 csr=- trap=- halt=0 mip=00000080
1579: pc=80000100 inst=00170713 next=80000104 rd=14 val=00000001 mem=- csr=- trap=- halt=0 mip=00000080
1580: pc=80000104 inst=80e1aa23 next=80000108 rd=0 val=00000000 mem=w:800020ac:4:00000001 csr=- trap=- halt=0 mip=00000080
1581: pc=80000108 inst=8081a703 next=8000010c rd=14 val=00000001 mem=r:800020a0:4:00000001 csr=- trap=- halt=0 mip=00000080
1582: pc=8000010c inst=00070863 next=80000110 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=00000080
1583: pc=80000110 inst=80c1a703 next=80000114 rd=14 val=00000000 mem=r:800020a4:4:00000000 csr=- trap=- halt=0 mip=00000080
1584: pc=80000114 inst=00170713 next=80000118 rd=14 val=00000001 mem=- csr=- trap=- halt=0 mip=00000080
1585: pc=80000118 inst=80e1a623 next=8000011c rd=0 val=00000000 mem=w:800020a4:4:00000001 csr=- trap=- halt=0 mip=00000080
1586: pc=8000011c inst=8141a703 next=80000120 rd=14 val=00000001 mem=r:800020ac:4:00000001 csr=- trap=- halt=0 mip=00000080
1587: pc=80000120 inst=8101a783 next=80000124 rd=15 val=00000006 mem=r:800020a8:4:00000006 csr=- trap=- halt=0 mip=00000080
1588: pc=80000124 inst=04f77463 next=80000128 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=00000080
1589: pc=80000128 inst=0200c7b7 next=8000012c rd=15 val=0200c000 mem=- csr=- trap=- halt=0 mip=00000080
1590: pc=8000012c inst=0200c5b7 next=80000130 rd=11 val=0200c000 mem=- csr=- trap=- halt=0 mip=00000080
1591: pc=80000130 inst=ffc78793 next=80000134 rd=15 val=0200bffc mem=- csr=- trap=- halt=0 mip=00000080
1592: pc=80000134 inst=ff858593 next=80000138 rd=11 val=0200bff8 mem=- csr=- trap=- halt=0 mip=00000080
1593: pc=80000138 inst=0007a703 next=8000013c rd=14 val=00000000 mem=r:0200bffc:4:00000000 csr=- trap=- halt=0 mip=00000080
1594: pc=8000013c inst=0005a603 next=80000140 rd=12 val=00000639 mem=r:0200bff8:4:00000639 csr=- trap=- halt=0 mip=00000080
1595: pc=80000140 inst=0007a683 next=80000144 rd=13 val=00000000 mem=r:0200bffc:4:00000000 csr=- trap=- halt=0 mip=00000080
```

Cycle by cycle:

- 1525: the `add` at `8000023c` retires; the next instruction is the `divu` at `80000240`.
- 1526..1554 (`idle 29`): the `divu` is issued and the divider holds the core. Nothing retires.
- 1555: `mtime` reaches `mtimecmp`, `mip.MTIP` becomes 1 and the interrupt is taken in this
  cycle, while the division is still in progress. The record is a trap, not an instruction:
  `pc=80000240`, `trap=80000007:00000000` (`mcause` = machine timer interrupt, `mtval` = 0),
  `next=80000044` (`mtvec`, the trap vector). `mepc` is the `divu` itself, which did not retire:
  the 29 cycles the divider spent on it are lost (they count as the trap's "other" cycle, not as
  divider cycles).
- 1556..1572: the trap vector saves the caller-saved registers (`addi sp,sp,-64`, then 16 `sw`).
- 1573: `jal timer_trap`; 1574: `csrr a4, mcause` reads `80000007`; the handler then counts the
  tick and reads `mtime` from the CLINT (`0200bff8`) to move `mtimecmp` on.
- After the handler's `mret`, the `divu` at `80000240` is issued again from the start and takes
  35 cycles (`idle 34` + its record), as measured for every interrupt in Q1.

### 5.2 Exercise 3.10: a WFI's wait and wake-up

`q2-irq-default.log` (default `irqtrap`), the first WFI:

```text
28990: pc=800002cc inst=8101a703 next=800002d0 rd=14 val=00000008 mem=r:800020a0:4:00000008 csr=- trap=- halt=0 mip=-
28991: pc=800002d0 inst=0ee7f663 next=800002d4 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
28992: pc=800002d4 inst=00800693 next=800002d8 rd=13 val=00000008 mem=- csr=- trap=- halt=0 mip=-
30477: idle 1485
30478: pc=800002d8 inst=10500073 next=800002dc rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
30479: pc=800002dc inst=3006a073 next=800002e0 rd=0 val=00000000 mem=- csr=300:00001888 trap=- halt=0 mip=00000080
30480: pc=800002e0 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
30481: pc=80000044 inst=fc010113 next=80000048 rd=2 val=803fffb0 mem=- csr=- trap=- halt=0 mip=00000080
30482: pc=80000048 inst=00112023 next=8000004c rd=0 val=00000000 mem=w:803fffb0:4:8000027c csr=- trap=- halt=0 mip=00000080
30483: pc=8000004c inst=00512223 next=80000050 rd=0 val=00000000 mem=w:803fffb4:4:800020ac csr=- trap=- halt=0 mip=00000080
30484: pc=80000050 inst=00612423 next=80000054 rd=0 val=00000000 mem=w:803fffb8:4:803fffd4 csr=- trap=- halt=0 mip=00000080
30485: pc=80000054 inst=00712623 next=80000058 rd=0 val=00000000 mem=w:803fffbc:4:00000000 csr=- trap=- halt=0 mip=00000080
30486: pc=80000058 inst=00a12823 next=8000005c rd=0 val=00000000 mem=w:803fffc0:4:00000009 csr=- trap=- halt=0 mip=00000080
```

Cycle by cycle:

- 28990..28992: `while (ticks < limit)` reads `ticks`, and `li a3, 8` prepares the `MIE` bit.
  `MIE` is clear here.
- 28993..30477 (`idle 1485`): the `wfi` at `800002d8` waits for an interrupt. Nothing retires.
- 30478: `mtime` reaches `mtimecmp`, the timer interrupt is pending and enabled in `mie`, so the
  `wfi` wakes up and retires, although `mstatus.MIE` is 0: the interrupt is not taken yet.
- 30479: `csrs mstatus, a3` sets `MIE` (`csr=300:00001888`); the record shows
  `mip=00000080` (`MTIP` pending).
- 30480: with `MIE` set and `MTIP` pending, the interrupt is taken before the next instruction
  (`csrc mstatus` at `800002e0`): trap record `pc=800002e0`, `trap=80000007:00000000`,
  `next=80000044`. `mepc` = `800002e0`.
- 30481: the trap vector starts (`addi sp,sp,-64`).

## 6. Questions

Assigned parameters (`make my-params`):

```text
T3.Q2.TICK_DIVISOR = 21
```

Predictions, each committed and pushed before its run (`git reflog show --date=iso origin/main`):

| Question | Prediction commit (pushed) | Measurement commit (pushed) |
|---|---|---|
| Q2 | `a3eefb2` (12:02:32) | `99a43f1` (12:06:38) |
| Q1 | `f05ca94` (12:11:21) | `d5246d1` (12:15:03) |
| Q3 | `b3f6fc1` (12:18:11) | `f18dc52` (12:23:26) |

### Q1. Where does the timer land?

Program: `software/programs/q1timer/main.c`, a copy of `irqtrap` (line `q1timer privileged T3` in
`software/programs/MANIFEST`), `PERIOD = 1500`, `TICKS = 6`, with this division in the loop of
`checksum`:

```c
sum += x / (uint32_t) (i + 3);
```

The compiler inlined `checksum` into `main`; the loop is `8000022c`..`80000254` and the division is
`80000240: divu a2,a5,a4`.

Commands:

```text
make -C ../software q1timer ARCH=rv32im_zicsr
make sim ELF=../build/sw/mycpu/rv32im_zicsr/q1timer.elf SIM_ARGS=+retire-log=q1timer.log
```

Result: `cycles=143706 instret=37550`.

Three interrupts:

Retire-log excerpt of the first three interrupts (`prev` = the line before the trap record;
each record is prefixed with its cycle):

```text
prev: idle 29
1555: pc=80000240 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
1556: pc=80000044 inst=fc010113 next=80000048 rd=2 val=803fffb0 mem=- csr=- trap=- halt=0 mip=00000080
--
prev: idle 30
3094: pc=80000240 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
3095: pc=80000044 inst=fc010113 next=80000048 rd=2 val=803fffb0 mem=- csr=- trap=- halt=0 mip=00000080
--
prev: idle 30
4633: pc=80000240 inst=00000000 next=80000044 rd=0 val=00000000 mem=- csr=- trap=80000007:00000000 halt=0 mip=00000080
4634: pc=80000044 inst=fc010113 next=80000048 rd=2 val=803fffb0 mem=- csr=- trap=- halt=0 mip=00000080
--
```

| Interrupt | Cycle when `mtime` reached `mtimecmp` (= trap cycle) | Trap record (cycle) | Instruction it preceded | Divider cycles lost | Cycles of the `divu` after `mret` |
|---:|---:|---:|---|---:|---:|
| 1 | 1555 | 1555 | `80000240: divu a2,a5,a4` | 29 | 35 |
| 2 | 3094 | 3094 | `80000240: divu a2,a5,a4` | 30 | 35 |
| 3 | 4633 | 4633 | `80000240: divu a2,a5,a4` | 30 | 35 |

All six interrupts in the checksum land on the `divu` at `0x80000240` (traps in cycles 1555, 3094,
4633, 6172, 7711, 9250, 1539 apart): 29 divider cycles lost for the first, 30 for each of the
other five. After each `mret` the `divu` takes 35 cycles (34 idle + retire).

The interrupt is taken in the first cycle in which `mtime >= mtimecmp`, so the cycle in which
`mtime` reached `mtimecmp` is the cycle of the trap record. Each trap record has
`pc=80000240` (the `divu`, which becomes `mepc`), `trap=80000007:00000000` and
`next=80000044`.

`cycles - instret` over the whole run:

| Event | Count | Cycles |
|---|---:|---:|
| divisions (`idle 34`) | 3030 | 3030 x 34 = 103020 |
| interrupted divisions (lost divider cycles) | 6 | 29 + 5 x 30 = 179 |
| WFI waits | 2 | 2949 |
| traps | 8 | 8 x 1 = 8 |
| **total** | | **106156** |

`143706 - 37550 = 106156`.

### Q2. The tick divisor

Default run (`TICK_DIVISOR=1`):

```text
make sim ELF=../build/sw/mycpu/rv32im_zicsr/irqtrap.elf SIM_ARGS=+retire-log=q2-irq-default.log
make sim ELF=../build/sw/mycpu/rv32im_zicsr/perf.elf
```

`irqtrap`:

```text
checksum: 88080046
ticks: 6
wfi: 2 more ticks, woken at least twice
mie: 00000000, mip.MTIP: 1, bad causes: 0
perf: 6 of 8 ticks landed in the checksum
cycles=35528 instret=31550
```

```text
$ grep '^idle' q2-irq-default.log | sort | uniq -c | sort -rn
     30 idle 34
      1 idle 1485
      1 idle 1465
```

`cycles - instret = 35528 - 31550 = 3978 = 30*34 + (1485 + 1465) + 8*1`
(30 divisions, two WFI waits, 8 timer traps of one cycle each).

`perf`:

```text
work: 50cc2483
perf: mcycle 3552
perf: minstret 1410
perf: event 1 (divider busy) 2142
perf: event 2 (taken branch or jump) 128
perf: event 3 (trap taken) 0
perf: event 4 (load-use stall) 0
perf: event 5 (flush bubble) 0
perf: event 6 (I-side wait) 0
perf: event 7 (D-side wait) 0
perf: event 8 (other) 0
partition: mcycle - minstret equals the sum of events 1, 4, 5, 6, 7, 8
traps in the loop: 0
taken branches counted: yes
cycles=17028 instret=12846
```

Prediction for `TICK_DIVISOR=21` (`notes/t3-q2.md`, commit `a3eefb2`): 256122 cycles.

Run with `TICK_DIVISOR=21`:

```text
make verilator TICK_DIVISOR=21
make sim TICK_DIVISOR=21 ELF=../build/sw/mycpu/rv32im_zicsr/irqtrap.elf SIM_ARGS=+retire-log=q2-irq-21.log
make sim TICK_DIVISOR=21 ELF=../build/sw/mycpu/rv32im_zicsr/perf.elf
make cosim-programs TICK_DIVISOR=21
```

`irqtrap`:

```text
/home/used97223203/ca2026-mycpu/build/t3-tick21/Vsim +elf=../build/sw/mycpu/rv32im_zicsr/irqtrap.elf +max-cycles=500000000 +stamp='id=Q36151419 email=d97223203@gmail.com head=c2679e2b6715 nonce=459d8d2b3f66 pred=T3.Q2@99a43f1810'
checksum: 88080046
ticks: 6
wfi: 2 more ticks, woken at least twice
mie: 00000000, mip.MTIP: 1, bad causes: 0
perf: 0 of 8 ticks landed in the checksum
cycles=256122 instret=192178
```

Measured `cycles=256122 instret=192178`, `perf: 0 of 8 ticks landed in the checksum`. Ticks at
31543, 63064, 94585, 126106, 157627, 189148; WFI 1 and 2 retire at 221089 and 252610.
Measured 256122 = predicted 256122.

`perf`:

```text
work: 50cc2483
perf: mcycle 3552
perf: minstret 1410
perf: event 1 (divider busy) 2142
perf: event 2 (taken branch or jump) 128
perf: event 3 (trap taken) 0
perf: event 4 (load-use stall) 0
perf: event 5 (flush bubble) 0
perf: event 6 (I-side wait) 0
perf: event 7 (D-side wait) 0
perf: event 8 (other) 0
partition: mcycle - minstret equals the sum of events 1, 4, 5, 6, 7, 8
traps in the loop: 0
taken branches counted: yes
cycles=17028 instret=12846
```

`make cosim-programs TICK_DIVISOR=21`:

```text
  RUN      irqtrap (+retire-log)
[info] PASS perf: 12846 records in 17028 cycles (4182 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 192186 records in 256122 cycles (63936 without a record) agree with the golden model, exit 0
```

The change of `irqtrap`'s cycle count, from the number of ticks and the two WFI waits:

- Cycle 56 reads `mtime = floor(55/21) = 2`, so `mtimecmp = 1502` and tick 1 comes at
  `21 x 1502 + 1 = 31543`. The checksum ends at about cycle 28172, before tick 1, so no tick lands
  in it, and the program busy-waits in `while (ticks < TICKS)` for all six ticks.
- Each period is `1501 x 21 = 31521` cycles; the `while` exits at about 189205 instead of 28577:
  about +160628 cycles.
- The two WFI waits grow from about 1500 to about 31500 cycles each: from the `while` exit to WFI
  2's retirement takes about 63405 cycles instead of 3439, about +59966.
- `35528 + 160628 + 59966 = 256122`.

Lines that change and lines that do not:

| Program | Line | `TICK_DIVISOR=1` | `TICK_DIVISOR=21` |
|---|---|---|---|
| `irqtrap` | `checksum`, `ticks`, `wfi`, `mie` | same | same |
| `irqtrap` | `perf: ... ticks landed in the checksum` | 6 of 8 | 0 of 8 |
| `irqtrap` | `cycles`, `instret` | 35528, 31550 | 256122, 192178 |
| `perf` | every line | same | same |

- `irqtrap` prints what the handler counted (6 ticks, then 2 more in WFI, the MTIP check), not
  when the ticks came, so these lines do not depend on the tick rate. Only the `perf:` line
  depends on timing: with 21 cycles per tick the first tick comes after the checksum is done, so
  none lands in it.
- `cycles` grows because the program waits for 8 ticks that are 21 times longer; `instret`
  grows too, because the waiting for the first 6 ticks is the busy loop
  `while (ticks < TICKS)`, which retires instructions (only the 2 WFI waits retire nothing).
- `perf` uses no timer interrupt and its counters count clock cycles, not `mtime` ticks, so
  its output is identical.

`make cosim-programs TICK_DIVISOR=21` still agrees: the golden model does not run a timer of
its own. It takes `irqtrap`'s timer interrupts from the `mip` of the core's records (T3
README), so it takes each interrupt at the same record as the core, whatever the tick rate.
`192186 records = 192178 instructions + 8 traps`, and the `63936` cycles without a record are
the divisions and the two WFI waits.

### Q3. Counters around your own code

Function: `q3_work` in `software/programs/q3count/main.c` (line `q3count privileged T3` in
`software/programs/MANIFEST`), measured as `perf` does (event n on `mhpmcounter<n + 2>`, frozen,
zeroed, released, frozen again):

```c
for (int i = 1; i <= 96; i++) {
    uint32_t x = (uint32_t) i * 2654435761u + 17u;
    uint32_t divisor = (uint32_t) (i % 13 + 3);
    data[i - 1] = x;
    acc += x / divisor;
    if (x & 1)
        acc ^= x % 97u;
    else
        acc += x >> 3;
}
```

The counters are released at `800000f0: csrw mcountinhibit,a5` (`a5 = 0`) and frozen at
`800001a4: csrw mcountinhibit,a5` (`a5 = 2045`). In between, the only branches are
`80000164: beqz t4,80000194` (taken when `x` is even) and `8000019c: bne a2,t1,80000120` (the loop);
there is no `jal` or `jalr`.

Prediction of event 2 (`notes/t3-q3.md`, commit `b3f6fc1`):

```text
beqz taken when x is even, i.e. i odd: 48 of i = 1..96
bne  taken for every iteration but the last: 95
event 2 = 48 + 95 = 143
```

Commands:

```text
make -C ../software q3count ARCH=rv32im_zicsr
make sim ELF=../build/sw/mycpu/rv32im_zicsr/q3count.elf
```

```text
work: 5b89b9aa
perf: mcycle 5821
perf: minstret 2557
perf: event 1 (divider busy) 3264
perf: event 2 (taken branch or jump) 143
perf: event 3 (trap taken) 0
perf: event 4 (load-use stall) 0
perf: event 5 (flush bubble) 0
perf: event 6 (I-side wait) 0
perf: event 7 (D-side wait) 0
perf: event 8 (other) 0
partition: mcycle - minstret equals the sum of events 1, 4, 5, 6, 7, 8
traps in the loop: 0
taken branches counted: yes
cycles=19425 instret=14121
```

| Counter | Value |
|---|---:|
| `mcycle` | 5821 |
| `minstret` | 2557 |
| event 1 (divider busy) | 3264 |
| event 2 (taken branch or jump) | 143 |
| event 3 (trap taken) | 0 |
| event 4 (load-use stall) | 0 |
| event 5 (flush bubble) | 0 |
| event 6 (I-side wait) | 0 |
| event 7 (D-side wait) | 0 |
| event 8 (other) | 0 |

Partition identity: `mcycle - minstret = 5821 - 2557 = 3264 = event 1 + 4 + 5 + 6 + 7 + 8 =
3264 + 0 + 0 + 0 + 0 + 0`. Event 2 = 143, as predicted; event 1 = `96 x 34 = 3264`.

The final `csrw mcountinhibit` moved one instruction later (after the read of `mcycle`):

Program `software/programs/q3late/main.c` (line `q3late privileged T3` in the MANIFEST), the
same as `q3count` except the end of the measurement:

```c
__asm__ volatile(ZICSR_ON
                 "csrr %0, mcycle\n\tcsrw mcountinhibit, %1" ZICSR_OFF
                 : "=&r"(c[0])
                 : "r"(INHIBIT_ALL));
c[1] = CSRR(minstret);
```

```text
make -C ../software q3late ARCH=rv32im_zicsr
make sim ELF=../build/sw/mycpu/rv32im_zicsr/q3late.elf
```

```text
work: 5b89b9aa
perf: mcycle 5820
perf: minstret 2558
perf: event 1 (divider busy) 3264
perf: event 2 (taken branch or jump) 143
perf: event 3 (trap taken) 0
perf: event 4 (load-use stall) 0
perf: event 5 (flush bubble) 0
perf: event 6 (I-side wait) 0
perf: event 7 (D-side wait) 0
perf: event 8 (other) 0
partition: mcycle - minstret differs from the sum of events 1, 4, 5, 6, 7, 8
traps in the loop: 0
taken branches counted: yes
cycles=19531 instret=14227
```

| Counter | Normal | Freeze one instruction later |
|---|---:|---:|
| `mcycle` | 5821 | 5820 |
| `minstret` | 2557 | 2558 |
| events 1..8 | as above | unchanged |

The partition then differs (`5820 - 2558 = 3262` vs `3264`).

What each counter does with the instruction that is now before the freeze (the `csrr mcycle`):

- `mcycle`: the `csrr` reads it in its own cycle, before that cycle and the cycle of the
  following `csrw mcountinhibit` are counted, so it reads 1 less than the frozen value of the
  normal run (5820 vs 5821).
- `minstret`: it is read after the freeze, and the `csrr mcycle` retired while it was still
  counting, so it counts one more instruction (2558 vs 2557).
- events 1..8: the `csrr` retires in one cycle with no stall, no branch and no trap, so no event
  counts it; they are unchanged.

So `mcycle - minstret = 5820 - 2558 = 3262`, 2 less than the partition sum 3264: the identity
holds only when every counter covers the same cycles, which the late freeze breaks.
