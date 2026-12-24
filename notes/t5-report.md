# CA2026 Lab3 T5: SoC with AXI4-Lite

Student ID: Q36151419
Repository: https://github.com/d97223203920118/ca2026-mycpu

## 1. Test logs

### `make test` (summary lines)

```text
[info] Run completed in 14 minutes, 26 seconds.
[info] Total number of tests run: 116
[info] Suites: completed 14, aborted 0
[info] Tests: succeeded 116, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 868 s (0:14:28.0), completed Dec 24, 2026, 11:17:52 PM
```

### `make test-riscv-tests`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT= sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "soc/testOnly mycpu.soc.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The SoC with the Stall pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 4 of 4 passed
[info] The SoC with the Forward pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 4 of 4 passed
[info] The SoC with the EarlyBranch pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 4 of 4 passed
[info] Run completed in 1 minute, 5 seconds.
[info] Total number of tests run: 3
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 3, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 67 s (0:01:07.0), completed Dec 24, 2026, 11:42:58 PM
```

### `make test-riscv-tests MUTANT=no-decerr` (must fail)

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=no-decerr sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "soc/testOnly mycpu.soc.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The SoC with the Forward pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant no-decerr: must fail) *** FAILED ***
[info]   List("t3mi-misaligned: instruction 57 (cycle 136):
[info]     core:  8000005c  0025a603  lw a2, 2(a1)             a2 <- 0x00000000, mem[0x30000004] -> 0x0 (4 bytes)
[info]     model: 8000005c  0025a603  lw a2, 2(a1)             trap: mcause 0x00000005 mtval 0x30000004, pc <- 0x800000c0
[info]     fields that differ:
[info]       nextPc: core 0x80000060, model 0x800000c0
[info]       rd: core 12, model 0
[info]       mem.valid: core true, model false
[info]       trap.valid: core false, model true
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800000e0  30200073  mret                     pc <- 0x80000050
[info]       80000050  00400293  addi t0, zero, 4         t0 <- 0x00000004
[info]       80000054  00500513  addi a0, zero, 5         a0 <- 0x00000005
[info]       80000058  02549663  bne s1, t0, 0x80000084", "t5bus-decerr: instruction 16 (cycle 35):
[info]     core:  80000024  0005a303  lw t1, 0(a1)             t1 <- 0x00000000, mem[0x30000000] -> 0x0 (4 bytes)
[info]     model: 80000024  0005a303  lw t1, 0(a1)             trap: mcause 0x00000005 mtval 0x30000000, pc <- 0x80000100
[info]     fields that differ:
[info]       nextPc: core 0x80000028, model 0x80000100
[info]       rd: core 6, model 0
[info]       mem.valid: core true, model false
[info]       trap.valid: core false, model true
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  00000e93  addi t4, zero, 0         t4 <- 0x00000000
[info]       80000018  00000e97  auipc t4, 0x0            t4 <- 0x80000018
[info]       8000001c  010e8e93  addi t4, t4, 16          t4 <- 0x80000028
[info]       80000020  300005b7  lui a1, 0x30000          a1 <- 0x30000000") was not empty
[info]   t3mi-misaligned: instruction 57 (cycle 136):
[info]     core:  8000005c  0025a603  lw a2, 2(a1)             a2 <- 0x00000000, mem[0x30000004] -> 0x0 (4 bytes)
[info]     model: 8000005c  0025a603  lw a2, 2(a1)             trap: mcause 0x00000005 mtval 0x30000004, pc <- 0x800000c0
[info]     fields that differ:
[info]       nextPc: core 0x80000060, model 0x800000c0
[info]       rd: core 12, model 0
[info]       mem.valid: core true, model false
[info]       trap.valid: core false, model true
[info]     the model had mstatus 0x1880, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800000e0  30200073  mret                     pc <- 0x80000050
[info]       80000050  00400293  addi t0, zero, 4         t0 <- 0x00000004
[info]       80000054  00500513  addi a0, zero, 5         a0 <- 0x00000005
[info]       80000058  02549663  bne s1, t0, 0x80000084
[info]   t5bus-decerr: instruction 16 (cycle 35):
[info]     core:  80000024  0005a303  lw t1, 0(a1)             t1 <- 0x00000000, mem[0x30000000] -> 0x0 (4 bytes)
[info]     model: 80000024  0005a303  lw t1, 0(a1)             trap: mcause 0x00000005 mtval 0x30000000, pc <- 0x80000100
[info]     fields that differ:
[info]       nextPc: core 0x80000028, model 0x80000100
[info]       rd: core 6, model 0
[info]       mem.valid: core true, model false
[info]       trap.valid: core false, model true
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000014  00000e93  addi t4, zero, 0         t4 <- 0x00000000
[info]       80000018  00000e97  auipc t4, 0x0            t4 <- 0x80000018
[info]       8000001c  010e8e93  addi t4, t4, 16          t4 <- 0x80000028
[info]       80000020  300005b7  lui a1, 0x30000          a1 <- 0x30000000 (RiscvTestsSpec.scala:42)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 8 of 9 passed
[info]   + t5bus: 3 of 4 passed
[info] Run completed in 22 seconds, 755 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
[error] (soc / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 24 s, completed Dec 24, 2026, 11:43:30 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

### `make test-riscv-tests MUTANT=ram-wstrb-reversed` (must fail)

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=ram-wstrb-reversed sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "soc/testOnly mycpu.soc.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The SoC with the Forward pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant ram-wstrb-reversed: must fail) *** FAILED ***
[info]   List("rv32ui-ld_st: instruction 16 (cycle 39):
[info]     core:  80000040  00010703  lb a4, 0(sp)             a4 <- 0xffffffef, mem[0x80000ec0] -> 0xef (1 bytes)
[info]     model: 80000040  00010703  lb a4, 0(sp)             a4 <- 0xffffffdd, mem[0x80000ec0] -> 0xdd (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0xffffffef, model 0xffffffdd
[info]       mem.data: core 0x000000ef, model 0x000000dd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000030  00001117  auipc sp, 0x1            sp <- 0x80001030
[info]       80000034  e9010113  addi sp, sp, -368        sp <- 0x80000ec0
[info]       80000038  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]       8000003c  00110023  sb ra, 0(sp)             mem[0x80000ec0] <- 0xdd (1 bytes)", "rv32ui-sb: instruction 18 (cycle 41):
[info]     core:  80000048  00010703  lb a4, 0(sp)             a4 <- 0xffffffef, mem[0x800004d0] -> 0xef (1 bytes)
[info]     model: 80000048  00010703  lb a4, 0(sp)             a4 <- 0xffffffaa, mem[0x800004d0] -> 0xaa (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0xffffffef, model 0xffffffaa
[info]       mem.data: core 0x000000ef, model 0x000000aa
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  faa00093  addi ra, zero, -86       ra <- 0xffffffaa
[info]       8000003c  00000797  auipc a5, 0x0            a5 <- 0x8000003c
[info]       80000040  01478793  addi a5, a5, 20          a5 <- 0x80000050
[info]       80000044  00110023  sb ra, 0(sp)             mem[0x800004d0] <- 0xaa (1 bytes)", "rv32ui-sh: instruction 18 (cycle 41):
[info]     core:  80000048  00011703  lh a4, 0(sp)             a4 <- 0xffffbeef, mem[0x80000550] -> 0xbeef (2 bytes)
[info]     model: 80000048  00011703  lh a4, 0(sp)             a4 <- 0x000000aa, mem[0x80000550] -> 0xaa (2 bytes)
[info]     fields that differ:
[info]       rdValue: core 0xffffbeef, model 0x000000aa
[info]       mem.data: core 0x0000beef, model 0x000000aa
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  0aa00093  addi ra, zero, 170       ra <- 0x000000aa
[info]       8000003c  00000797  auipc a5, 0x0            a5 <- 0x8000003c
[info]       80000040  01478793  addi a5, a5, 20          a5 <- 0x80000050
[info]       80000044  00111023  sh ra, 0(sp)             mem[0x80000550] <- 0xaa (2 bytes)", "rv32ui-st_ld: instruction 16 (cycle 39):
[info]     core:  80000040  00010703  lb a4, 0(sp)             a4 <- 0xffffffef, mem[0x80000740] -> 0xef (1 bytes)
[info]     model: 80000040  00010703  lb a4, 0(sp)             a4 <- 0xffffffdd, mem[0x80000740] -> 0xdd (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0xffffffef, model 0xffffffdd
[info]       mem.data: core 0x000000ef, model 0x000000dd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000030  00000117  auipc sp, 0x0            sp <- 0x80000030
[info]       80000034  71010113  addi sp, sp, 1808        sp <- 0x80000740
[info]       80000038  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]       8000003c  00110023  sb ra, 0(sp)             mem[0x80000740] <- 0xdd (1 bytes)") was not empty
[info]   rv32ui-ld_st: instruction 16 (cycle 39):
[info]     core:  80000040  00010703  lb a4, 0(sp)             a4 <- 0xffffffef, mem[0x80000ec0] -> 0xef (1 bytes)
[info]     model: 80000040  00010703  lb a4, 0(sp)             a4 <- 0xffffffdd, mem[0x80000ec0] -> 0xdd (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0xffffffef, model 0xffffffdd
[info]       mem.data: core 0x000000ef, model 0x000000dd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000030  00001117  auipc sp, 0x1            sp <- 0x80001030
[info]       80000034  e9010113  addi sp, sp, -368        sp <- 0x80000ec0
[info]       80000038  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]       8000003c  00110023  sb ra, 0(sp)             mem[0x80000ec0] <- 0xdd (1 bytes)
[info]   rv32ui-sb: instruction 18 (cycle 41):
[info]     core:  80000048  00010703  lb a4, 0(sp)             a4 <- 0xffffffef, mem[0x800004d0] -> 0xef (1 bytes)
[info]     model: 80000048  00010703  lb a4, 0(sp)             a4 <- 0xffffffaa, mem[0x800004d0] -> 0xaa (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0xffffffef, model 0xffffffaa
[info]       mem.data: core 0x000000ef, model 0x000000aa
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  faa00093  addi ra, zero, -86       ra <- 0xffffffaa
[info]       8000003c  00000797  auipc a5, 0x0            a5 <- 0x8000003c
[info]       80000040  01478793  addi a5, a5, 20          a5 <- 0x80000050
[info]       80000044  00110023  sb ra, 0(sp)             mem[0x800004d0] <- 0xaa (1 bytes)
[info]   rv32ui-sh: instruction 18 (cycle 41):
[info]     core:  80000048  00011703  lh a4, 0(sp)             a4 <- 0xffffbeef, mem[0x80000550] -> 0xbeef (2 bytes)
[info]     model: 80000048  00011703  lh a4, 0(sp)             a4 <- 0x000000aa, mem[0x80000550] -> 0xaa (2 bytes)
[info]     fields that differ:
[info]       rdValue: core 0xffffbeef, model 0x000000aa
[info]       mem.data: core 0x0000beef, model 0x000000aa
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  0aa00093  addi ra, zero, 170       ra <- 0x000000aa
[info]       8000003c  00000797  auipc a5, 0x0            a5 <- 0x8000003c
[info]       80000040  01478793  addi a5, a5, 20          a5 <- 0x80000050
[info]       80000044  00111023  sh ra, 0(sp)             mem[0x80000550] <- 0xaa (2 bytes)
[info]   rv32ui-st_ld: instruction 16 (cycle 39):
[info]     core:  80000040  00010703  lb a4, 0(sp)             a4 <- 0xffffffef, mem[0x80000740] -> 0xef (1 bytes)
[info]     model: 80000040  00010703  lb a4, 0(sp)             a4 <- 0xffffffdd, mem[0x80000740] -> 0xdd (1 bytes)
[info]     fields that differ:
[info]       rdValue: core 0xffffffef, model 0xffffffdd
[info]       mem.data: core 0x000000ef, model 0x000000dd
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000030  00000117  auipc sp, 0x0            sp <- 0x80000030
[info]       80000034  71010113  addi sp, sp, 1808        sp <- 0x80000740
[info]       80000038  fdd00093  addi ra, zero, -35       ra <- 0xffffffdd
[info]       8000003c  00110023  sb ra, 0(sp)             mem[0x80000740] <- 0xdd (1 bytes) (RiscvTestsSpec.scala:42)
[info]   + rv32ui: 36 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 4 of 4 passed
[info] Run completed in 20 seconds, 821 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
[error] (soc / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 22 s, completed Dec 24, 2026, 11:43:56 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

### `make test-riscv-tests MUTANT=vga-no-id` (must fail)

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=vga-no-id sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "soc/testOnly mycpu.soc.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The SoC with the Forward pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant vga-no-id: must fail) *** FAILED ***
[info]   List("t5bus-devices: instruction 14 (cycle 31):
[info]     core:  8000001c  0002a303  lw t1, 0(t0)             t1 <- 0x00000000, mem[0x20000000] -> 0x0 (4 bytes)
[info]     model: 8000001c  0002a303  lw t1, 0(t0)             t1 <- 0x56474101, mem[0x20000000] -> 0x56474101 (4 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x56474101
[info]       mem.data: core 0x00000000, model 0x56474101
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  29700393  addi t2, zero, 663       t2 <- 0x00000297
[info]       80000010  02731c63  bne t1, t2, 0x80000048
[info]       80000014  00500513  addi a0, zero, 5         a0 <- 0x00000005
[info]       80000018  200002b7  lui t0, 0x20000          t0 <- 0x20000000") was not empty
[info]   t5bus-devices: instruction 14 (cycle 31):
[info]     core:  8000001c  0002a303  lw t1, 0(t0)             t1 <- 0x00000000, mem[0x20000000] -> 0x0 (4 bytes)
[info]     model: 8000001c  0002a303  lw t1, 0(t0)             t1 <- 0x56474101, mem[0x20000000] -> 0x56474101 (4 bytes)
[info]     fields that differ:
[info]       rdValue: core 0x00000000, model 0x56474101
[info]       mem.data: core 0x00000000, model 0x56474101
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000000c  29700393  addi t2, zero, 663       t2 <- 0x00000297
[info]       80000010  02731c63  bne t1, t2, 0x80000048
[info]       80000014  00500513  addi a0, zero, 5         a0 <- 0x00000005
[info]       80000018  200002b7  lui t0, 0x20000          t0 <- 0x20000000 (RiscvTestsSpec.scala:42)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 3 of 4 passed
[info] Run completed in 23 seconds, 638 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
[error] (soc / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 25 s, completed Dec 24, 2026, 11:44:25 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

### `make test-riscv-tests MUTANT=uart-no-hold` (must fail)

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=uart-no-hold sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "soc/testOnly mycpu.soc.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The SoC with the Forward pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant uart-no-hold: must fail) *** FAILED ***
[info]   List("t5bus-uart: exit 3: case 1 failed") was not empty
[info]   t5bus-uart: exit 3: case 1 failed (RiscvTestsSpec.scala:42)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 3 of 4 passed
[info] Run completed in 23 seconds, 228 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
[error] (soc / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 24 s, completed Dec 24, 2026, 11:44:53 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

### `make test-riscv-tests MUTANT=sra` (must fail)

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=sra sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "soc/testOnly mycpu.soc.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The SoC with the Forward pipeline
[info] - should pass every rv32ui, rv32um, t3mi and t5bus test (mutant sra: must fail) *** FAILED ***
[info]   List("rv32ui-lui: instruction 17 (cycle 38):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "rv32ui-sra: instruction 20 (cycle 41):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001", "rv32ui-srai: instruction 18 (cycle 39):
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
[info]   rv32ui-lui: instruction 17 (cycle 38):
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
[info]   rv32ui-sra: instruction 20 (cycle 41):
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
[info]   rv32ui-srai: instruction 18 (cycle 39):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:42)
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info]   + t5bus: 4 of 4 passed
[info] Run completed in 22 seconds, 859 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.soc.RiscvTestsSpec
[error] (soc / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 24 s, completed Dec 24, 2026, 11:45:21 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

### `make test-programs`

```text
  TOPGEN   soc/runMain mycpu.soc.Emit /home/used97223203/ca2026-mycpu/build/t5-forward/gen uartDivider=16 variant=Forward divLatency=34 tickDivisor=1 syncRead=1 ramWait=0 bootRom=/home/used97223203/ca2026-mycpu/build/sw/boot/boot.bin
  VERILATE /home/used97223203/ca2026-mycpu/build/t5-forward/Vsim
  CXXWARN  main.cpp elf.cpp obs.cpp uart.cpp vga.cpp phone.cpp
PASS add (exit 0, 1 lines, cycles=1466 instret=580)
PASS lw (exit 0, 1 lines, cycles=904 instret=365)
PASS beq (exit 0, 1 lines, cycles=527 instret=221)
PASS fibonacci (exit 0, 6 lines, cycles=3987500 instret=2552650)
PASS quicksort (exit 0, 2 lines, cycles=42871 instret=25616)
PASS sb (exit 0, 11 lines, cycles=23681 instret=10047)
PASS strings (exit 0, 9 lines, cycles=21200 instret=8580)
PASS muldiv (exit 0, 31 lines, cycles=252247 instret=92364)
PASS jit (exit 42, 1 lines, cycles=1728 instret=802)
PASS qrcode (exit 0, 132 lines, cycles=5920339 instret=3217141)
PASS dhrystone (exit 0, 17 lines, cycles=546127 instret=273310)
PASS duremark (exit 0, 7 lines, cycles=1781611 instret=941354)
PASS ecall (exit 0, 8 lines, cycles=9498 instret=4752)
PASS irqtrap (exit 0, 4 lines, cycles=49478 instret=31557)
PASS hazards (exit 0, 1 lines, cycles=908 instret=511)
PASS perf (exit 0, 4 lines, cycles=30577 instret=13007)
PASS quiz-arith (exit 0, 7 lines, cycles=6082428 instret=3287228)
PASS quiz-sine (exit 0, 5 lines, cycles=8384481 instret=4570967)
PASS quiz-nn (exit 0, 7 lines, cycles=6139954 instret=3521398)
PASS quiz-enc (exit 0, 11 lines, cycles=7568230 instret=4405075)
PASS q1timer (exit 0, 4 lines, cycles=157522 instret=37557)
PASS q3count (exit 0, 4 lines, cycles=32833 instret=14238)
PASS q3late (exit 0, 4 lines, cycles=33053 instret=14344)
PASS q2seq (exit 0, 1 lines, cycles=2272 instret=1127)
PASS q3csr (exit 0, 1 lines, cycles=2175 instret=930)
check-model (expected): PASS (25 programs, T5, rv32im_zicsr)
```

### `make check-rv32emu`

```text
PASS add (exit 0, a0 0, 1 lines, cycles=1466 instret=580)
PASS lw (exit 0, a0 0, 1 lines, cycles=904 instret=365)
PASS beq (exit 0, a0 0, 1 lines, cycles=527 instret=221)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=3987500 instret=2552650)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=42871 instret=25616)
PASS sb (exit 0, a0 0, 11 lines, cycles=23681 instret=10047)
PASS strings (exit 0, a0 0, 9 lines, cycles=21200 instret=8580)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=252247 instret=92364)
PASS jit (exit 42, a0 42, 1 lines, cycles=1728 instret=802)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=5920339 instret=3217141)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=546127 instret=273310)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1781611 instret=941354)
PASS hazards (exit 0, a0 0, 1 lines, cycles=908 instret=511)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=6082428 instret=3287228)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=8384481 instret=4570967)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=6139954 instret=3521398)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=7568230 instret=4405075)
PASS q2seq (exit 0, a0 0, 1 lines, cycles=2272 instret=1127)
check-model (rv32emu): PASS (18 programs, T5, rv32im_zicsr)
```

### `make cosim-programs`

```text
  RUN      fibonacci (+retire-log)
  RUN      quicksort (+retire-log)
  RUN      sb (+retire-log)
  RUN      strings (+retire-log)
  RUN      muldiv (+retire-log)
  RUN      jit (+retire-log)
  RUN      qrcode (+retire-log)
  RUN      dhrystone (+retire-log)
  RUN      duremark (+retire-log)
  RUN      ecall (+retire-log)
  RUN      perf (+retire-log)
  RUN      irqtrap (+retire-log)
  RUN      vgatest (+retire-log)
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS fibonacci: 2552650 records in 3987500 cycles (1434850 without a record) agree with the golden model, exit 0
[info] PASS quicksort: 25616 records in 42871 cycles (17255 without a record) agree with the golden model, exit 0
[info] PASS sb: 10047 records in 23681 cycles (13634 without a record) agree with the golden model, exit 0
[info] PASS strings: 8580 records in 21200 cycles (12620 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92364 records in 252247 cycles (159883 without a record) agree with the golden model, exit 0
[info] PASS jit: 802 records in 1728 cycles (926 without a record) agree with the golden model, exit 42
[info] PASS qrcode: 3217141 records in 5920339 cycles (2703198 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 273310 records in 546127 cycles (272817 without a record) agree with the golden model, exit 0
[info] PASS duremark: 941354 records in 1781611 cycles (840257 without a record) agree with the golden model, exit 0
[info] PASS ecall: 4760 records in 9498 cycles (4738 without a record) agree with the golden model, exit 0
[info] PASS perf: 13007 records in 30577 cycles (17570 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 31565 records in 49478 cycles (17913 without a record) agree with the golden model, exit 0
[info] PASS vgatest: 679701 records in 1609895 cycles (930194 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 3287228 records in 6082428 cycles (2795200 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 4570967 records in 8384481 cycles (3813514 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 3521398 records in 6139954 cycles (2618556 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4405075 records in 7568230 cycles (3163155 without a record) agree with the golden model, exit 0
```

### `make check-vga check-qr check-shell`

```text
  RUN     vgatest.elf: 1 frame(s), cycles=1609895 instret=679701
  RUN     nyancat.elf: 1 frame(s), cycles=1609362 instret=513512
  PASS    vgatest-1: equals the golden frame
  PASS    nyancat-1: equals the golden frame
  MUTANT  VGA_SHIFT=1: the picture one pixel late
  RUN     vgatest.elf: 1 frame(s), cycles=1609895 instret=679701
  RUN     nyancat.elf: 1 frame(s), cycles=1609362 instret=513512
  PASS    vgatest-1: differs from the golden frame, as it must
  PASS    nyancat-1: differs from the golden frame, as it must
  OK      check-vga
  RUN     qrcode-vga.elf: 6 frame(s), cycles=13368058 instret=5300209
  PASS    qr-classic: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-color: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-dots: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-rounded: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-gradient: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-logo: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-classic: equals the golden frame
  PASS    qr-color: equals the golden frame
  PASS    qr-dots: equals the golden frame
  PASS    qr-rounded: equals the golden frame
  PASS    qr-gradient: equals the golden frame
  PASS    qr-logo: equals the golden frame
  MUTANT  QR_MUTANT=1: format information of another mask
  RUN     qrcode-vga.elf: 6 frame(s), cycles=14208062 instret=5652056
  PASS    qr-classic: does not decode, as it must (read: '')
  PASS    qr-color: does not decode, as it must (read: '')
  PASS    qr-dots: does not decode, as it must (read: '')
  PASS    qr-rounded: does not decode, as it must (read: '')
  PASS    qr-gradient: does not decode, as it must (read: '')
  PASS    qr-logo: does not decode, as it must (read: '')
  OK      check-qr
  RUN     console on PUTC: exit 5, cycles=16477787 instret=7531539
  PASS    console on PUTC: the session printed the expected text (239 lines)
  RUN     console on the UART: exit 5, cycles=17164906 instret=7915387
  PASS    console on the UART: the session printed the expected text (239 lines)
  PASS    qr-classic: decodes to https://github.com/sysprog21/ca2026-mycpu
  PASS    qr-logo-text: decodes to sysprog21
  PASS    qr-classic: equals the golden frame
  PASS    nyancat-1: equals the golden frame
  OK      check-shell
```

## 2. ACT4 summary

`build/act4/run/mycpu-t5-forward/summary.log` from `make act4`:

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

`build/bench/t5.csv` from `make bench`:

```text
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit,hpm_cycles,hpm_instret,hpm1,hpm2,hpm3,hpm4,hpm5,hpm6,hpm7,hpm8
T5,Stall,rv32i_zicsr,dhrystone,592545,244520,2.423,480,DMIPS/MHz*1000,683070,285840,2.390,0,592599,244541,0,43509,0,121000,87018,43509,96503,28
T5,Stall,rv32i_zicsr,duremark,4265194,1909832,2.233,4689,DureMark/MHz*1000,4357413,1951748,2.233,0,4265479,1909846,0,396716,0,832878,793432,396716,332555,52
T5,Stall,rv32i_zicsr,qrcode-table-L,2220584,1071305,2.073,-,-,11636071,5613035,2.073,0,2220608,1071321,0,194121,0,439799,388242,194121,127091,34
T5,Stall,rv32i_zicsr,qrcode-table-M,2200430,1061124,2.074,-,-,11636071,5613035,2.073,0,2200454,1061140,0,189879,0,438621,379758,189879,131022,34
T5,Stall,rv32i_zicsr,qrcode-table-Q,3005499,1455942,2.064,-,-,11636071,5613035,2.073,0,3005523,1455958,0,266083,0,583252,532166,266083,168030,34
T5,Stall,rv32i_zicsr,qrcode-table-H,3869288,1881629,2.056,-,-,11636071,5613035,2.073,0,3869312,1881645,0,348306,0,737216,696612,348306,205499,34
T5,Stall,rv32i_zicsr,qrcode-bitwise-L,2350434,1136195,2.069,-,-,12389611,5995014,2.067,0,2350458,1136211,0,204077,0,477553,408154,204077,124429,34
T5,Stall,rv32i_zicsr,qrcode-bitwise-M,2414918,1170095,2.064,-,-,12389611,5995014,2.067,0,2414942,1170111,0,206324,0,498696,412648,206324,127129,34
T5,Stall,rv32i_zicsr,qrcode-bitwise-Q,3243625,1576474,2.058,-,-,12389611,5995014,2.067,0,3243649,1576490,0,284323,0,650339,568646,284323,163817,34
T5,Stall,rv32i_zicsr,qrcode-bitwise-H,4046511,1972502,2.051,-,-,12389611,5995014,2.067,0,4046535,1972518,0,361340,0,787825,722680,361340,202138,34
T5,Stall,rv32im_zicsr,dhrystone,588045,243020,2.420,483,DMIPS/MHz*1000,661666,273354,2.421,0,588099,243041,0,43509,0,118000,87018,43509,96503,28
T5,Stall,rv32im_zicsr,duremark,2060586,921133,2.237,9705,DureMark/MHz*1000,2116190,941358,2.248,0,2060871,921147,0,142033,0,383438,284066,142033,330135,52
T5,Stall,rv32im_zicsr,qrcode-table-L,1489058,630122,2.363,-,-,7683531,3217229,2.388,0,1489082,630138,92174,83410,0,386424,166820,83410,130082,34
T5,Stall,rv32im_zicsr,qrcode-table-M,1505529,637716,2.361,-,-,7683531,3217229,2.388,0,1505553,637732,92548,83770,0,390250,167540,83770,133679,34
T5,Stall,rv32im_zicsr,qrcode-table-Q,1966182,825486,2.382,-,-,7683531,3217229,2.388,0,1966206,825502,133824,108706,0,508756,217412,108706,171972,34
T5,Stall,rv32im_zicsr,qrcode-table-H,2448302,1023198,2.393,-,-,7683531,3217229,2.388,0,2448326,1023214,176936,134044,0,635155,268088,134044,210855,34
T5,Stall,rv32im_zicsr,qrcode-bitwise-L,1618911,695003,2.329,-,-,8437120,3599069,2.344,0,1618935,695019,92173,93366,0,424208,186732,93366,127403,34
T5,Stall,rv32im_zicsr,qrcode-bitwise-M,1720020,746678,2.304,-,-,8437120,3599069,2.344,0,1720044,746694,92547,100215,0,450355,200430,100215,129769,34
T5,Stall,rv32im_zicsr,qrcode-bitwise-Q,2204319,946013,2.330,-,-,8437120,3599069,2.344,0,2204343,946029,133823,126946,0,575876,253892,126946,167743,34
T5,Stall,rv32im_zicsr,qrcode-bitwise-H,2625553,1114075,2.357,-,-,8437120,3599069,2.344,0,2625577,1114091,176935,147078,0,685803,294156,147078,207480,34
T5,Forward,rv32i_zicsr,dhrystone,483045,244520,1.975,589,DMIPS/MHz*1000,562184,285419,1.970,0,483099,244541,0,43509,0,11500,87018,43509,96503,28
T5,Forward,rv32i_zicsr,duremark,3491741,1909832,1.828,5727,DureMark/MHz*1000,3567689,1951378,1.828,0,3491984,1909846,0,396716,0,59383,793432,396716,332555,52
T5,Forward,rv32i_zicsr,qrcode-table-L,1820626,1071305,1.699,-,-,9566887,5611223,1.705,0,1820650,1071321,0,194121,0,39841,388242,194121,127091,34
T5,Forward,rv32i_zicsr,qrcode-table-M,1801894,1061124,1.698,-,-,9566887,5611223,1.705,0,1801918,1061140,0,189879,0,40085,379758,189879,131022,34
T5,Forward,rv32i_zicsr,qrcode-table-Q,2473953,1455942,1.699,-,-,9566887,5611223,1.705,0,2473977,1455958,0,266083,0,51706,532166,266083,168030,34
T5,Forward,rv32i_zicsr,qrcode-table-H,3195015,1881629,1.698,-,-,9566887,5611223,1.705,0,3195039,1881645,0,348306,0,62943,696612,348306,205499,34
T5,Forward,rv32i_zicsr,qrcode-bitwise-L,1911762,1136195,1.683,-,-,10099925,5993158,1.685,0,1911786,1136211,0,204077,0,38881,408154,204077,124429,34
T5,Forward,rv32i_zicsr,qrcode-bitwise-M,1954786,1170095,1.671,-,-,10099925,5993158,1.685,0,1954810,1170111,0,206324,0,38564,412648,206324,127129,34
T5,Forward,rv32i_zicsr,qrcode-bitwise-Q,2643367,1576474,1.677,-,-,10099925,5993158,1.685,0,2643391,1576490,0,284323,0,50081,568646,284323,163817,34
T5,Forward,rv32i_zicsr,qrcode-bitwise-H,3320342,1972502,1.683,-,-,10099925,5993158,1.685,0,3320366,1972518,0,361340,0,61656,722680,361340,202138,34
T5,Forward,rv32im_zicsr,dhrystone,481545,243020,1.982,590,DMIPS/MHz*1000,546127,273310,1.998,0,481599,243041,0,43509,0,11500,87018,43509,96503,28
T5,Forward,rv32im_zicsr,duremark,1736373,921133,1.885,11518,DureMark/MHz*1000,1781611,941354,1.893,0,1736616,921147,0,142033,0,59183,284066,142033,330135,52
T5,Forward,rv32im_zicsr,qrcode-table-L,1145968,630122,1.819,-,-,5920339,3217141,1.840,0,1145992,630138,92174,83410,0,43334,166820,83410,130082,34
T5,Forward,rv32im_zicsr,qrcode-table-M,1158504,637716,1.817,-,-,5920339,3217141,1.840,0,1158528,637732,92548,83770,0,43225,167540,83770,133679,34
T5,Forward,rv32im_zicsr,qrcode-table-Q,1513644,825486,1.834,-,-,5920339,3217141,1.840,0,1513668,825502,133824,108706,0,56218,217412,108706,171972,34
T5,Forward,rv32im_zicsr,qrcode-table-H,1882096,1023198,1.839,-,-,5920339,3217141,1.840,0,1882120,1023214,176936,134044,0,68949,268088,134044,210855,34
T5,Forward,rv32im_zicsr,qrcode-bitwise-L,1237076,695003,1.780,-,-,6453110,3598981,1.793,0,1237100,695019,92173,93366,0,42373,186732,93366,127403,34
T5,Forward,rv32im_zicsr,qrcode-bitwise-M,1311368,746678,1.756,-,-,6453110,3598981,1.793,0,1311392,746694,92547,100215,0,41703,200430,100215,129769,34
T5,Forward,rv32im_zicsr,qrcode-bitwise-Q,1683035,946013,1.779,-,-,6453110,3598981,1.793,0,1683059,946029,133823,126946,0,54592,253892,126946,167743,34
T5,Forward,rv32im_zicsr,qrcode-bitwise-H,2007411,1114075,1.802,-,-,6453110,3598981,1.793,0,2007435,1114091,176935,147078,0,67661,294156,147078,207480,34
T5,EarlyBranch,rv32i_zicsr,dhrystone,442542,244520,1.810,643,DMIPS/MHz*1000,512277,285371,1.795,0,442590,244541,0,43509,0,35000,23009,43509,96503,28
T5,EarlyBranch,rv32i_zicsr,duremark,3353664,1909832,1.756,5963,DureMark/MHz*1000,3421660,1951484,1.753,0,3353885,1909846,0,396716,0,327609,387101,396716,332555,58
T5,EarlyBranch,rv32i_zicsr,qrcode-table-L,1683218,1071305,1.571,-,-,8811046,5611447,1.570,0,1683240,1071321,0,194121,0,100752,189921,194121,127091,34
T5,EarlyBranch,rv32i_zicsr,qrcode-table-M,1668093,1061124,1.572,-,-,8811046,5611447,1.570,0,1668115,1061140,0,189879,0,100690,185350,189879,131022,34
T5,EarlyBranch,rv32i_zicsr,qrcode-table-Q,2282851,1455942,1.568,-,-,8811046,5611447,1.570,0,2282873,1455958,0,266083,0,131532,261236,266083,168030,34
T5,EarlyBranch,rv32i_zicsr,qrcode-table-H,2942240,1881629,1.564,-,-,8811046,5611447,1.570,0,2942262,1881645,0,348306,0,163435,343343,348306,205499,34
T5,EarlyBranch,rv32i_zicsr,qrcode-bitwise-L,1763532,1136195,1.552,-,-,9280865,5993298,1.549,0,1763554,1136211,0,204077,0,99792,199011,204077,124429,34
T5,EarlyBranch,rv32i_zicsr,qrcode-bitwise-M,1802881,1170095,1.541,-,-,9280865,5993298,1.549,0,1802903,1170111,0,206324,0,99169,200136,206324,127129,34
T5,EarlyBranch,rv32i_zicsr,qrcode-bitwise-Q,2432276,1576474,1.543,-,-,9280865,5993298,1.549,0,2432298,1576490,0,284323,0,129907,277727,284323,163817,34
T5,EarlyBranch,rv32i_zicsr,qrcode-bitwise-H,3053224,1972502,1.548,-,-,9280865,5993298,1.549,0,3053246,1972518,0,361340,0,162148,355068,361340,202138,34
T5,EarlyBranch,rv32im_zicsr,dhrystone,441042,243020,1.815,645,DMIPS/MHz*1000,498813,273310,1.825,0,441090,243041,0,43509,0,35000,23009,43509,96503,28
T5,EarlyBranch,rv32im_zicsr,duremark,1686780,921133,1.831,11856,DureMark/MHz*1000,1728351,941379,1.836,0,1687001,921147,0,142033,0,163009,130619,142033,330135,58
T5,EarlyBranch,rv32im_zicsr,qrcode-table-L,1117811,630122,1.774,-,-,5758403,3217163,1.790,0,1117833,630138,92174,83410,0,106436,75559,83410,130082,34
T5,EarlyBranch,rv32im_zicsr,qrcode-table-M,1130118,637716,1.772,-,-,5758403,3217163,1.790,0,1130140,637732,92548,83770,0,106402,75975,83770,133679,34
T5,EarlyBranch,rv32im_zicsr,qrcode-table-Q,1478932,825486,1.792,-,-,5758403,3217163,1.790,0,1478954,825502,133824,108706,0,139760,99156,108706,171972,34
T5,EarlyBranch,rv32im_zicsr,qrcode-table-H,1842356,1023198,1.801,-,-,5758403,3217163,1.790,0,1842378,1023214,176936,134044,0,174400,122895,134044,210855,34
T5,EarlyBranch,rv32im_zicsr,qrcode-bitwise-L,1198092,695003,1.724,-,-,6228555,3599025,1.731,0,1198114,695019,92173,93366,0,105467,84652,93366,127403,34
T5,EarlyBranch,rv32im_zicsr,qrcode-bitwise-M,1264873,746678,1.694,-,-,6228555,3599025,1.731,0,1264895,746694,92547,100215,0,104872,90764,100215,129769,34
T5,EarlyBranch,rv32im_zicsr,qrcode-bitwise-Q,1628329,946013,1.721,-,-,6228555,3599025,1.731,0,1628351,946029,133823,126946,0,138126,115650,126946,167743,34
T5,EarlyBranch,rv32im_zicsr,qrcode-bitwise-H,1953323,1114075,1.753,-,-,6228555,3599025,1.731,0,1953345,1114091,176935,147078,0,173104,134623,147078,207480,34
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

### 5.1 Exercise 5.1: the master holds each VALID until its own READY

The third store of `dev_loop` in `q3dev` (Q3), `sw t3, 0(t1)` to PUTC. One cycle is 2 ps.

![A store to PUTC](T5-Q3-PUTC-UPLOAD-AND-REPLACE.png)

The five AXI signals at the top belong to the data master (`d_master`), the four below
`io_putc_valid` to the shell of SimCtrl (`shell_2`).

| Cycle (ps) | AWVALID/AWREADY | WVALID/WREADY | BVALID | putc_valid | Shell AWREADY, WREADY |
|---|:---:|:---:|:---:|:---:|:---:|
| 4749..4751 | 1/1 | 1/1 | 0 | 0 | 1, 1 |
| 4751..4753 | 0/0 | 0/0 | 0 | 1 | 0, 0 |
| 4753..4755 | 0/0 | 0/0 | 1 | 0 | 1, 1 |

- 4749..4751: the store starts. The master raises AWVALID and WVALID together. Both READYs are
  high in this cycle, so both transfers are done, and each VALID may go low.
- 4751..4753: both VALIDs are low. If one READY had been low, that VALID alone would have stayed
  high, with the same payload, until its own READY. The shell holds the address and the data in its
  one-entry buffers, so its READYs are low, and it shows the request to SimCtrl, which takes the
  character: `putc_valid` is high for exactly this cycle.
- 4753..4755: the shell returns the registered response. BREADY is always high in the master, so B
  is transferred at once. The core gets its response in this cycle, and the store leaves MEM.

### 5.2 Exercise 5.4: the word of a synchronous-read memory on the R channel

One fetch in the run of Q2 (`RAM_WAIT=2`): the instruction at `80000728`, through the
instruction port of the RAM.

![One fetch and one load with RAM_WAIT=2](T5-Q2-READ-UPLOAD-AND-REPLACE.png)

From the top: the clock, the AR and R channels of the instruction master, those of the data master,
and `fresh`, `io_data` and `kept` of the read channel of the RAM's instruction port.

| Cycle (ps) | ARVALID/ARREADY | fresh | io_data | kept | RVALID | RDATA |
|---|:---:|:---:|---|---|:---:|---|
| 12008257..259 | 1/1 (`80000728`) | 0 | 00000000 | 00a70733 | 1 (word before) | 00a70733 |
| 12008259..261 | 0/0 | 1 | **00039863** | 00a70733 | 0 | **00039863** |
| 12008261..263 | 0/0 | 0 | 00000000 | **00039863** | 0 | **00039863** |
| 12008263..265 | 1/1 (`8000072c`) | 0 | 00000000 | **00039863** | 1 | **00039863** |

- 12008257..259: AR is transferred. In the same cycle the word before it is returned.
- 12008259..261: the memory gives the word on `io_data`, in this cycle only (`fresh` = 1). RDATA
  takes it from there, and it is written into `kept` at the end of the cycle.
- 12008261..263: `io_data` no longer has the word. RDATA comes from `kept`.
- 12008263..265: the two wait states are over and RVALID is high. RDATA is still the right word,
  only because `kept` saved it. Without `kept` the core would have received `00000000`.

## 6. Questions

Assigned parameters (`make my-params`):

```text
T5.Q1.BENCHMARK        qrcode-table-L
T5.Q1.VARIANT          Forward
T5.Q2.RAM_WAIT         2
T5.Q2.BENCHMARK        qrcode-table-Q
T5.Q3.DEVICE           PUTC (SimCtrl)
```

`git log --format='%h %ad %s' -- notes/` for T5:

```text
903c2e6 2026-12-25 02:08:22 +0800 Add T5 Q3 measurement
54f6f1b 2026-12-25 02:05:01 +0800 Add T5 Q3 program and prediction
4b8564f 2026-12-25 01:37:09 +0800 Add T5 Q1 and Q2 measurements
acf2a32 2026-12-25 01:33:26 +0800 Add T5 Q1 estimate and its disclosure
265c723 2026-12-25 00:36:55 +0800 Add T5 Q2 prediction for RAM_WAIT=2
```

| Question | Prediction pushed | First run | Measurement pushed | Prediction before the run? |
|---|---|---|---|---|
| Q1 | `acf2a32` 01:33:37 | 00:00 (`make bench`) | `4b8564f` 01:37:22 | **No**, see the disclosure in Q1 |
| Q2 | `265c723` 00:37:04 | after 00:37:04 | `4b8564f` 01:37:22 | Yes |
| Q3 | `54f6f1b` 02:05:17 | 02:06 | `903c2e6` 02:08:33 | Yes |

### Q1. The price of the bus

From `notes/t5-q1.md`:

#### Disclosure: this prediction was not made before the first run

- `make bench` in `5-soc/` finished on 2026-12-25 00:00, before this file
  was pushed. It includes the runs that Q1 asks to predict.
- At 00:07 a script over the retire log of `qrcode` on Forward, made for
  Q2, also printed the L region: 630137 records and 515854 idle cycles.
  Their sum is the total that Q1 asks for on Forward.
- The Q2 measurement (`RAM_WAIT=2`, qrcode-table-Q) was seen before this
  was written.
- The measured T5 events of qrcode-table-L on EarlyBranch, and its cycle
  count, were seen before this was written.
- The derivation below uses only T4's numbers, the counts of loads and
  stores, and the waveform in the README.

這題就是看同一個 instruction 從 T4 換到 T5 之後，多花了哪些 cycle。

#### From bus-waves.png

從圖上可以先看出三件事：

- store 多 1 cycle，算在 `hpm7`（D-side wait）。
- load 多 1 cycle，也算在 `hpm7`。
- taken branch/jump 之後重新抓 instruction 多 1 cycle，算在 `hpm6`（I-side wait）。

store 和 load 是因為 T5 要等 AXI4-Lite 的 response；store 等 `B`，load 等 `R`。branch 則是 redirect 之後，要等新的 instruction fetch 回來。

#### Prediction

這裡先只用 T4 的數字和 bus-waves.png 來算，還沒有用 T5 跑出來的結果。

qrcode-table-L 的 T4 數字是：

```text
taken branch/jump = 83410
load              = 96262
store             = 33820
```

##### Forward

Forward 的 branch 在 EX 決定，圖上每個 redirect 多 1 個 I-side wait，所以：

```text
hpm6 = 1 * 83410 = 83410
hpm7 = 1 * (96262 + 33820)
     = 130082

hpm_cycles = 932500 + hpm6 + hpm7
           = 932500 + 83410 + 130082
           = 1145992
```

所以 Forward 的預測是 `1145992 cycles`。

##### EarlyBranch

EarlyBranch 雖然在 ID 就決定 branch，但 redirect 之後一樣要重新抓 target instruction。先照 waveform 做最直接的預測：每個 taken branch/jump 也多 1 個 I-side wait。

其他 event 先假設不變：程式、load/store 次數和 RAM response 都一樣，所以 load/store 還是多 `130082` cycles。

```text
hpm6 = 1 * 83410 = 83410
hpm7 = 1 * (96262 + 33820)
     = 130082

predicted hpm_cycles
  = 912193 + hpm6 + hpm7
  = 912193 + 83410 + 130082
  = 1125685
```

#### Measurement (added after the prediction commit acf2a32)

`build/bench/t5.csv` from `make bench`, qrcode-table-L, rv32im_zicsr:

| | hpm1 | hpm4 | hpm5 | hpm6 | hpm7 | hpm8 | hpm_cycles | Predicted | Difference |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Forward | 92174 | 43334 | 166820 | 83410 | 130082 | 34 | 1145992 | 1145992 | 0 |
| EarlyBranch | 92174 | 106436 | 75559 | 83410 | 130082 | 34 | 1117833 | 1125685 | -7852 |

EarlyBranch: hpm5 is 7851 lower than on T4 (83410) and hpm8 is 1 lower (35).

The 7851 are taken branches and jumps right behind a load or a store that they
do not wait for. The access stays in MEM one cycle longer on T5, so the branch
is held in EX, and the flush bubble behind it passes in that same cycle instead
of costing one of its own. The retire log (`q1-eb.log`) confirms the count: of
the 83410 taken branches and jumps, 7851 commit right after a load or a store
with no `idle` between them. Another 21005 follow a load with `idle 2`: they
wait for its value in ID, so nothing overlaps.

On Forward the branch is resolved in EX, after the access has left MEM, so there
is no such overlap and hpm5 does not change. The 1 cycle of hpm8 was not traced.

### Q2. Wait states

From `notes/t5-q2.md`:

#### Facts with RAM_WAIT=0

先把目前的 baseline 數字整理好：

- 指令數：825501
- idle cycles：688166
- load：127552 次
- store：44420 次
- taken branch/jump：108706 次

所以原本的 cycles 是：

    825501 + 688166 = 1513667 cycles

#### Fetch

先看一次 fetch 怎麼走。

在 RAM_WAIT=0 時，cycle t 送出 AR，下一個 cycle，也就是 t+1，會收到 R。
收到 R 的同一個 cycle 就可以送下一個 AR，所以連續兩個 word 之間差 1 cycle。

RAM_WAIT=2 之後，R 會變成在 t+3 回來。因此兩個連續 word 之間差 3 cycles，比原本多 2 cycles。

fetch 次數不能只看 retired instructions，因為 taken branch 或 jump 會先抓到一個錯的 sequential-path word，redirect 之後那個 word 會被丟掉。

因此 fetch 次數估成：

    825501 + 108706 = 934207 fetches

所以 fetch 多出來的時間是：

    2 * 934207 = 1868414 cycles

這裡每個 taken branch 只多算 1 個錯的 word，不是把 fetch depth=4 的 4 個位置全部算進去。因為 AXI master 一次只有一個 read outstanding，redirect 時主要就是丟掉那一個舊路徑 request。

#### Loads and stores

RAM_WAIT=0 時，資料存取的 response 是 1 cycle 後回來。
RAM_WAIT=2 時，load 的 R 和 store 的 B 都會變成 3 cycles 後回來，所以每一次資料存取多 2 cycles。

總資料存取次數是：

    127552 + 44420 = 171972 accesses

因此 load 和 store 總共多：

    2 * 171972 = 343944 cycles

#### Overlap

這裡不能直接把 fetch 和 data 的兩個數字全部相加。

從 Axi4LiteXbar.scala 的說明可以看出，RAM 對 instruction master 和 data master 各有一個 port；Axi4LiteRam.scala 也確實分成 I port 和 D port。所以 load/store 在等 D port 的時候，I port 還是可以繼續 fetch，不會互相卡住。

另外，除法卡住 EX 的那段時間，fetch 也不是完全停下來。它可以先把後面的指令放進 queue，等 divider 結束時就能直接繼續用。

所以如果直接加：

    1868414 + 343944

會把一部分同時發生的等待重複算到。我用兩個獨立 port 的簡化 overlap 估法，取兩邊增加量較大的那一個：

    max(1868414, 343944) = 1868414 cycles

如果完全不考慮 overlap，會得到：

    1513667 + 1868414 + 343944 = 3726025 cycles

這個數字比較像是沒有重疊時的上限，不是我最後採用的預測值。

#### Prediction

把 overlap 算進去後，我的預測是：

    1513667 + 1868414 = 3382081 cycles

所以預測 CPI：

    3382081 / 825501 ~= 4.097

也就是說，我預測 RAM_WAIT=2 時大約會是：

    cycles = 3382081
    CPI    = 4.097

這個預測是用 Forward、qrcode-table-Q、rv32im_zicsr、同步 RAM 和 RAM_WAIT=2 算的。之後實際跑出來的數字，再拿來和這裡比較。

#### Measurement (added after the prediction was pushed)

`make bench-one RAM_WAIT=2 BENCH_OUT=../build/q2.csv`, Forward, qrcode-table-Q:

| | Predicted | Measured |
|---|---:|---:|
| cycles | 3382081 | 3018943 (`hpm_cycles`) |
| CPI | 4.097 | 3.657 |

Events 1, 4, 5, 6, 7, 8: 133824, 56218, 217412, 1270071, 515916, 0.

#### Comparison, event by event

| Event | RAM_WAIT=0 | RAM_WAIT=2 | Change | Predicted change |
|---|---:|---:|---:|---:|
| 1 divider busy | 133824 | 133824 | 0 | 0 |
| 4 load-use stall | 56218 | 56218 | 0 | 0 |
| 5 flush bubble | 217412 | 217412 | 0 | 0 |
| 6 I-side wait | 108706 | 1270071 | +1161365 | +1868414 |
| 7 D-side wait | 171972 | 515916 | +343944 | +343944, then dropped by the max |
| 8 other | 34 | 0 | -34 | 0 |
| hpm_cycles | 1513668 | 3018943 | +1505275 | +1868414 |

- hpm7: 3 cycles per access instead of 1, exactly 2 * 171972 more. This wait is
  not hidden by the fetches, so taking the max of the two streams was wrong here.
- hpm6: 707049 cycles fewer than 2 per fetch. An I-side wait is counted only
  when ID is empty for that reason. While the core waits for the divider, for
  data or for a flush, the fetch unit goes on, and that part of its wait is hidden.
- The two errors have opposite signs, so the total is 363138 cycles too high.

#### One fetch and one load in a waveform

```text
make sim RAM_WAIT=2 MAX_CYCLES=6000300 ELF=../build/sw/mycpu/rv32im_zicsr/qrcode.elf \
  SIM_ARGS="+trace=q2w.fst +trace-start=6000000"
```

![One fetch and one load with RAM_WAIT=2](T5-Q2-READ-UPLOAD-AND-REPLACE.png)

| | AR transfer (cycle, ps) | Cycles between | R transfer (cycle, ps) |
|---|---|---:|---|
| fetch `80000728` | 12008257..259 | 2 | 12008263..265 |
| load `80003c64` | 12008257..259 | 2 | 12008263..265 |

R comes 3 cycles after AR, which is `1 + RAM_WAIT`, for both. The fetch and the load are in progress
in the same cycles, each on its own port of the RAM, so neither waits for the other. The next fetch
(`8000072c`) starts in the cycle of the R transfer: one word every 3 cycles.

### Q3. A device access

From `notes/t5-q3.md`; the waveform is the one of exercise 5.1 above:

Assigned device (`T5.Q3.DEVICE`): PUTC of SimCtrl. The program runs 64 RAM stores and then 64 PUTC stores on the Forward pipeline with `RAM_WAIT=0`.

`dev_loop` has the same three instructions as `ram_loop`:

```asm
dev_loop:
    sw      t3, 0(t1)
    addi    t2, t2, -1
    bnez    t2, dev_loop
```

#### Prediction

I count the cycle in which the store starts its memory access as the first MEM cycle.

| | RAM | PUTC |
|---|---:|---:|
| cycles of the store in MEM | 2 | 3 |
| cycles per iteration | 7 | 8 |

##### RAM store

For a RAM store, AW and W can be transferred in the first cycle. The RAM returns B one cycle after the later of those two transfers, so the store is in MEM for 2 cycles in total.

There are three instructions in one loop iteration: `sw`, `addi`, and `bnez`. The taken `bnez` on Forward also costs 2 flush bubbles and 1 I-side wait:

```text
cycles per RAM iteration
  = 2 (store in MEM) + 1 (addi) + 1 (bnez)
    + 2 (flush bubbles) + 1 (I-side wait)
  = 7 cycles
```

##### PUTC store

PUTC goes through `MemPortSlave`, so it takes one extra stage compared with the RAM:

1. AW and W are accepted into the shell's one-entry buffers.
2. In the next cycle, the shell sends the request to SimCtrl. SimCtrl accepts it and answers in that same cycle.
3. The shell registers that answer, so B is visible in the following cycle.

Therefore the store stays in MEM for 3 cycles. The loop still has the same `addi`, `bnez`, and Forward branch penalty:

```text
cycles per PUTC iteration
  = 3 (store in MEM) + 1 (addi) + 1 (bnez)
    + 2 (flush bubbles) + 1 (I-side wait)
  = 8 cycles
```

#### One PUTC store on the AXI bus

The crossbar does not add a cycle. `BREADY` is always high because the master is ready to accept the response.

| Cycle | AWVALID | AWREADY | WVALID | WREADY | BVALID | BREADY |
|---:|:---:|:---:|:---:|:---:|:---:|:---:|
| 1 | 1 | 1 | 1 | 1 | 0 | 1 |
| 2 | 0 | 0 | 0 | 0 | 0 | 1 |
| 3 | 0 | 0 | 0 | 0 | 1 | 1 |

Cycle 1 is the AXI write transfer: AW and W both enter `MemPortSlave`. In cycle 2, the shell presents the request to SimCtrl; SimCtrl responds immediately, but the shell puts that response into its registered B response. Therefore BVALID is not high until cycle 3. In cycle 3, BVALID and BREADY are both high, so the response is transferred and the store can leave MEM.

The main difference is therefore not SimCtrl itself. SimCtrl answers immediately. The extra cycle comes from the two registered steps in `MemPortSlave`: one cycle to show the buffered request to the device and one more cycle to show the registered B response.

#### Measurement (added after the prediction commit 54f6f1b)

`make sim ELF=../build/sw/mycpu/rv32im_zicsr/q3dev.elf SIM_ARGS="+retire-log=q3dev.log +trace=q3dev.fst"`

| | Predicted | Measured |
|---|---:|---:|
| RAM, cycles per iteration | 7 | 7 (63 of 63) |
| PUTC, cycles per iteration | 8 | 8 (63 of 63) |
| RAM, cycles of the store in MEM | 2 | 2 |
| PUTC, cycles of the store in MEM | 3 | 3 |

The third PUTC store in the waveform, 2 ps per cycle; cycle 1 ends at 4751 ps:

| Cycle | AWVALID/AWREADY | WVALID/WREADY | BVALID | putc_valid |
|---:|:---:|:---:|:---:|:---:|
| 1 | 1/1 | 1/1 | 0 | 0 |
| 2 | 0/0 | 0/0 | 0 | 1 |
| 3 | 0/0 | 0/0 | 1 | 0 |

These are the signals at the data master, as predicted. At the shell of SimCtrl,
AWREADY and WREADY are 0 in cycle 2 (the buffers are full) and 1 again in cycle 3
(the device took the request). The master does not see that 1: the crossbar
passes a READY on only to a master that asks.
