# CA2026 Lab3 T4: Five-Stage Pipeline

Student ID: Q36151419
Repository: https://github.com/d97223203920118/ca2026-mycpu

## 1. Test logs

### `make test` (summary lines; every ChiselSim spec on every variant)

```text
[info] Suites: completed 10, aborted 0
[info] Tests: succeeded 44, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 1145 s (0:19:05.0), completed Dec 21, 2026, 3:46:44 PM
```

### `make test-riscv-tests` (the spec runs the Stall, Forward and EarlyBranch pipelines)

```text
cd /home/used97223203/ca2026-mycpu && MUTANT= sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The Stall pipeline
[info] - should pass every rv32ui, rv32um and t3mi test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] The Forward pipeline
[info] - should pass every rv32ui, rv32um and t3mi test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] The EarlyBranch pipeline
[info] - should pass every rv32ui, rv32um and t3mi test
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 54 seconds, 800 milliseconds.
[info] Total number of tests run: 3
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 3, failed 0, canceled 0, ignored 0, pending 0
[info] All tests passed.
[success] Total time: 59 s, completed Dec 21, 2026, 3:59:09 PM
```

### `make test-riscv-tests MUTANT=<m> VARIANT=<v>` (each must fail)


#### `MUTANT=sra VARIANT=Stall`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=sra sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The Stall pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant sra: must fail) *** FAILED ***
[info]   List("rv32ui-lui: instruction 10 (cycle 26):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "rv32ui-sra: instruction 13 (cycle 31):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001", "rv32ui-srai: instruction 11 (cycle 29):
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
[info]   rv32ui-lui: instruction 10 (cycle 26):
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
[info]   rv32ui-sra: instruction 13 (cycle 31):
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
[info]   rv32ui-srai: instruction 11 (cycle 29):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 22 seconds, 115 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 23 s, completed Dec 21, 2026, 4:07:50 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=sra VARIANT=Forward`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=sra sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The Forward pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant sra: must fail) *** FAILED ***
[info]   List("rv32ui-lui: instruction 10 (cycle 20):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "rv32ui-sra: instruction 13 (cycle 23):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001", "rv32ui-srai: instruction 11 (cycle 21):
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
[info]   rv32ui-lui: instruction 10 (cycle 20):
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
[info]   rv32ui-sra: instruction 13 (cycle 23):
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
[info]   rv32ui-srai: instruction 11 (cycle 21):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 20 seconds, 133 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 21 s, completed Dec 21, 2026, 4:08:15 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=sra VARIANT=EarlyBranch`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=sra sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The EarlyBranch pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant sra: must fail) *** FAILED ***
[info]   List("rv32ui-lui: instruction 10 (cycle 20):
[info]     core:  80000044  4010d093  srai ra, ra, 1           ra <- 0x7ffff800
[info]     model: 80000044  4010d093  srai ra, ra, 1           ra <- 0xfffff800
[info]     fields that differ:
[info]       rdValue: core 0x7ffff800, model 0xfffff800
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000034  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       80000038  04709a63  bne ra, t2, 0x8000008c
[info]       8000003c  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000040  fffff0b7  lui ra, 0xfffff          ra <- 0xfffff000", "rv32ui-sra: instruction 13 (cycle 23):
[info]     core:  80000050  40c5d733  sra a4, a1, a2           a4 <- 0x40000000
[info]     model: 80000050  40c5d733  sra a4, a1, a2           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000040  58771463  bne a4, t2, 0x800005c8
[info]       80000044  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000048  800005b7  lui a1, 0x80000          a1 <- 0x80000000
[info]       8000004c  00100613  addi a2, zero, 1         a2 <- 0x00000001", "rv32ui-srai: instruction 11 (cycle 21):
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
[info]   rv32ui-lui: instruction 10 (cycle 20):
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
[info]   rv32ui-sra: instruction 13 (cycle 23):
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
[info]   rv32ui-srai: instruction 11 (cycle 21):
[info]     core:  80000048  4016d713  srai a4, a3, 1           a4 <- 0x40000000
[info]     model: 80000048  4016d713  srai a4, a3, 1           a4 <- 0xc0000000
[info]     fields that differ:
[info]       rdValue: core 0x40000000, model 0xc0000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000038  00000393  addi t2, zero, 0         t2 <- 0x00000000
[info]       8000003c  2a771463  bne a4, t2, 0x800002e4
[info]       80000040  00300193  addi gp, zero, 3         gp <- 0x00000003
[info]       80000044  800006b7  lui a3, 0x80000          a3 <- 0x80000000 (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 37 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 9 of 9 passed
[info] Run completed in 17 seconds, 587 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 19 s, completed Dec 21, 2026, 4:08:37 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=mtip-bit5 VARIANT=Stall`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=mtip-bit5 sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The Stall pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mtip-bit5: must fail) *** FAILED ***
[info]   List("t3mi-mtip: instruction 29 (cycle 66):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e5
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038", "t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records)") was not empty
[info]   t3mi-mtip: instruction 29 (cycle 66):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e5
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038
[info]   t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records) (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 1 minute, 7 seconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 68 s (0:01:08.0), completed Dec 21, 2026, 4:09:49 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=mtip-bit5 VARIANT=Forward`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=mtip-bit5 sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The Forward pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mtip-bit5: must fail) *** FAILED ***
[info]   List("t3mi-mtip: instruction 34 (cycle 61):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e4
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038", "t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records)") was not empty
[info]   t3mi-mtip: instruction 34 (cycle 61):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e4
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038
[info]   t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records) (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 1 minute, 5 seconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 66 s (0:01:06.0), completed Dec 21, 2026, 4:10:58 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=mtip-bit5 VARIANT=EarlyBranch`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=mtip-bit5 sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The EarlyBranch pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant mtip-bit5: must fail) *** FAILED ***
[info]   List("t3mi-mtip: instruction 34 (cycle 61):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e4
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038", "t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records)") was not empty
[info]   t3mi-mtip: instruction 34 (cycle 61):
[info]     core:  80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000020
[info]     model: 80000038  344025f3  csrrs a1, mip, zero      a1 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0x00000020, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x020
[info]     before it:
[info]       8000003c  fff68693  addi a3, a3, -1          a3 <- 0x000003e4
[info]       80000040  00200513  addi a0, zero, 2         a0 <- 0x00000002
[info]       80000044  04068863  beq a3, zero, 0x80000094
[info]       80000048  fe0588e3  beq a1, zero, 0x80000038 pc <- 0x80000038
[info]   t3mi-wfi: the program did not end within 200000 cycles (the core retired 15 records) (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 40 of 40 passed
[info]   + rv32um: 8 of 8 passed
[info]   + t3mi: 7 of 9 passed
[info] Run completed in 1 minute, 7 seconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 69 s (0:01:09.0), completed Dec 21, 2026, 4:12:11 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=no-forward-mem VARIANT=Forward`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=no-forward-mem sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The Forward pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-forward-mem: must fail) *** FAILED ***
[info]   List("rv32ui-add: instruction 1 (cycle 5):
[info]     core:  80000004  01028293  addi t0, t0, 16          t0 <- 0x9f06e8dd
[info]     model: 80000004  01028293  addi t0, t0, 16          t0 <- 0x80000010
[info]     fields that differ:
[info]       rdValue: core 0x9f06e8dd, model 0x80000010
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000000  00000297  auipc t0, 0x0            t0 <- 0x80000000", "rv32ui-addi: instruction 6 (cycle 16):
[info]     core:  80000034  00068713  addi a4, a3, 0           a4 <- 0xcbdfa40f
[info]     model: 80000034  00068713  addi a4, a3, 0           a4 <- 0x00000000
[info]     fields that differ:
[info]       rdValue: core 0xcbdfa40f, model 0x00000000
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000008  30529073  csrrw zero, mtvec, t0    mtvec <- 0x80000010
[info]       8000000c  0200006f  jal zero, 0x8000002c     pc <- 0x8000002c
[info]       8000002c  00200193  addi gp, zero, 2         gp <- 0x00000002
[info]       80000030  00000693  addi a3, zero, 0         a3 <- 0x00000000", "rv32ui-and: instruction 1 (cycle 5):
[info]     core:  80000004  01028293  addi t0, t0, 16          t0 <- 0x80000020
[info]     model: 80000004  01028293  addi t0, t0, 16          t0 <- 0x80000010
[info]     fields that differ:
[info]       rdValue: core 0x80000020, model 0x80000010
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000000  00000297  auipc t0, 0x0            t0 <- 0x80000000", "rv32ui-andi: instruction 6 (cycle 16):
[info]     core:  80000034  f0068693  addi a3, a3, -256        a3 <- 0xffffff00
[info]     model: 80000034  f0068693  addi a3, a3, -256        a3 <- 0xff00ff00
[info]     fields that differ:
[info]       rdValue: core 0xffffff00, model 0xff00ff00
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[... 990 lines of further mismatch reports omitted; the full log is build/report/t4/ ...]
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       80000000  00000297  auipc t0, 0x0            t0 <- 0x80000000 (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 0 of 40 passed
[info]   + rv32um: 0 of 8 passed
[info]   + t3mi: 0 of 9 passed
[info] Run completed in 8 seconds, 340 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 10 s, completed Dec 21, 2026, 4:12:52 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=no-forward-mem VARIANT=EarlyBranch`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=no-forward-mem sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The EarlyBranch pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-forward-mem: must fail) *** FAILED ***
[info]   chisel3.simulator.Exceptions$AssertionFailed: One or more assertions failed during Chiselsim simulation
[info] ------------------------------------------------------------------------------
[info] The following assertion failures were extracted from the log file:
[info]
[info]   lineNo  line
[info]   ----------------------------------------------------------------------------
[info]        0  [12720] %Error: CPU_Verification_Assert.sv:38: Assertion failed in TOP.svsimTestbench.dut.cpu.verification_assert: Assertion failed: EX and ID decide a branch differently
[info]
[info] For more information, see the complete log file:
[info]
[info]   /home/used97223203/ca2026-mycpu/4-pipeline/build/chiselsim/RiscvTestsSpec/The-EarlyBranch-pipeline/should-pass-every-rv32ui--rv32um-and-t3mi-test--mutant-no-forward-mem--must-fail-/workdir-verilator/simulation-log.txt
[info] ------------------------------------------------------------------------------
[info]   ...
[info] Run completed in 5 seconds, 289 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 6 s, completed Dec 21, 2026, 4:13:02 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=no-flush VARIANT=Stall`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=no-flush sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The Stall pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-flush: must fail) *** FAILED ***
[info]   List("rv32ui-add: instruction 132 (cycle 246):
[info]     core:  8000022c  01800393  addi t2, zero, 24        t2 <- 0x00000018
[info]     model: 80000210  00d00093  addi ra, zero, 13        ra <- 0x0000000d
[info]     fields that differ:
[info]       pc: core 0x8000022c, model 0x80000210
[info]       inst: core 0x01800393, model 0x00d00093
[info]       nextPc: core 0x80000230, model 0x80000214
[info]       rd: core 7, model 1
[info]       rdValue: core 0x00000018, model 0x0000000d
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000021c  00070313  addi t1, a4, 0           t1 <- 0x00000018
[info]       80000220  00120213  addi tp, tp, 1           tp <- 0x00000001
[info]       80000224  00200293  addi t0, zero, 2         t0 <- 0x00000002
[info]       80000228  fe5214e3  bne tp, t0, 0x80000210   pc <- 0x80000210", "rv32ui-addi: instruction 101 (cycle 201):
[info]     core:  800001b0  01800393  addi t2, zero, 24        t2 <- 0x00000018
[info]     model: 80000198  00d00093  addi ra, zero, 13        ra <- 0x0000000d
[info]     fields that differ:
[info]       pc: core 0x800001b0, model 0x80000198
[info]       inst: core 0x01800393, model 0x00d00093
[info]       nextPc: core 0x800001b4, model 0x8000019c
[info]       rd: core 7, model 1
[info]       rdValue: core 0x00000018, model 0x0000000d
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800001a0  00070313  addi t1, a4, 0           t1 <- 0x00000018
[info]       800001a4  00120213  addi tp, tp, 1           tp <- 0x00000001
[info]       800001a8  00200293  addi t0, zero, 2         t0 <- 0x00000002
[info]       800001ac  fe5216e3  bne tp, t0, 0x80000198   pc <- 0x80000198", "rv32ui-and: instruction 75 (cycle 163):
[info]     core:  80000148  0f0013b7  lui t2, 0xf001           t2 <- 0x0f001000
[info]     model: 80000124  ff0100b7  lui ra, 0xff010          ra <- 0xff010000
[... 1420 lines of further mismatch reports omitted; the full log is build/report/t4/ ...]
[info]       800000cc  30002af3  csrrs s5, mstatus, zero  s5 <- 0x00001880
[info]       800000d0  001a0a13  addi s4, s4, 1           s4 <- 0x00000001
[info]       800000d4  0004c863  blt s1, zero, 0x800000e4 pc <- 0x800000e4 (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 0 of 40 passed
[info]   + rv32um: 0 of 8 passed
[info]   + t3mi: 4 of 9 passed
[info] Run completed in 14 seconds, 217 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 15 s, completed Dec 21, 2026, 4:13:27 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

#### `MUTANT=no-flush VARIANT=Forward`

```text
cd /home/used97223203/ca2026-mycpu && MUTANT=no-flush sbt -batch -Dmycpu.build=/home/used97223203/ca2026-mycpu/build "pipeline/testOnly mycpu.pipeline.RiscvTestsSpec"
[info] welcome to sbt 1.13.1 (Ubuntu Java 17.0.21.1)
[info] loading settings for project ca2026-mycpu-build from plugins.sbt...
[info] loading project definition from /home/used97223203/ca2026-mycpu/project
[info] loading settings for project root from build.sbt...
[info] set current project to ca2026-mycpu (in build file:/home/used97223203/ca2026-mycpu/)
[info] RiscvTestsSpec:
[info] The Forward pipeline
[info] - should pass every rv32ui, rv32um and t3mi test (mutant no-flush: must fail) *** FAILED ***
[info]   List("rv32ui-add: instruction 132 (cycle 142):
[info]     core:  8000022c  01800393  addi t2, zero, 24        t2 <- 0x00000018
[info]     model: 80000210  00d00093  addi ra, zero, 13        ra <- 0x0000000d
[info]     fields that differ:
[info]       pc: core 0x8000022c, model 0x80000210
[info]       inst: core 0x01800393, model 0x00d00093
[info]       nextPc: core 0x80000230, model 0x80000214
[info]       rd: core 7, model 1
[info]       rdValue: core 0x00000018, model 0x0000000d
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       8000021c  00070313  addi t1, a4, 0           t1 <- 0x00000018
[info]       80000220  00120213  addi tp, tp, 1           tp <- 0x00000001
[info]       80000224  00200293  addi t0, zero, 2         t0 <- 0x00000002
[info]       80000228  fe5214e3  bne tp, t0, 0x80000210   pc <- 0x80000210", "rv32ui-addi: instruction 101 (cycle 111):
[info]     core:  800001b0  01800393  addi t2, zero, 24        t2 <- 0x00000018
[info]     model: 80000198  00d00093  addi ra, zero, 13        ra <- 0x0000000d
[info]     fields that differ:
[info]       pc: core 0x800001b0, model 0x80000198
[info]       inst: core 0x01800393, model 0x00d00093
[info]       nextPc: core 0x800001b4, model 0x8000019c
[info]       rd: core 7, model 1
[info]       rdValue: core 0x00000018, model 0x0000000d
[info]     the model had mstatus 0x1800, mie 0x000 and (sampled) mip 0x000
[info]     before it:
[info]       800001a0  00070313  addi t1, a4, 0           t1 <- 0x00000018
[info]       800001a4  00120213  addi tp, tp, 1           tp <- 0x00000001
[info]       800001a8  00200293  addi t0, zero, 2         t0 <- 0x00000002
[info]       800001ac  fe5216e3  bne tp, t0, 0x80000198   pc <- 0x80000198", "rv32ui-and: instruction 75 (cycle 85):
[info]     core:  80000148  0f0013b7  lui t2, 0xf001           t2 <- 0x0f001000
[info]     model: 80000124  ff0100b7  lui ra, 0xff010          ra <- 0xff010000
[... 1426 lines of further mismatch reports omitted; the full log is build/report/t4/ ...]
[info]       800000cc  30002af3  csrrs s5, mstatus, zero  s5 <- 0x00001880
[info]       800000d0  001a0a13  addi s4, s4, 1           s4 <- 0x00000001
[info]       800000d4  0004c863  blt s1, zero, 0x800000e4 pc <- 0x800000e4 (RiscvTestsSpec.scala:41)
[info]   + rv32ui: 0 of 40 passed
[info]   + rv32um: 0 of 8 passed
[info]   + t3mi: 4 of 9 passed
[info] Run completed in 10 seconds, 577 milliseconds.
[info] Total number of tests run: 1
[info] Suites: completed 1, aborted 0
[info] Tests: succeeded 0, failed 1, canceled 0, ignored 0, pending 0
[info] *** 1 TEST FAILED ***
[error] Failed tests:
[error] 	mycpu.pipeline.RiscvTestsSpec
[error] (pipeline / Test / testOnly) sbt.TestsFailedException: Tests unsuccessful
[error] Total time: 12 s, completed Dec 21, 2026, 4:13:42 PM
make: *** [../sim/task.mk:252: test-riscv-tests] Error 1
```

### `VARIANT=Stall`


#### `make test-programs VARIANT=Stall`

```text
PASS add (exit 0, 1 lines, cycles=1273 instret=573)
PASS lw (exit 0, 1 lines, cycles=790 instret=358)
PASS beq (exit 0, 1 lines, cycles=455 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=3313496 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=44838 instret=25609)
PASS sb (exit 0, 11 lines, cycles=22088 instret=10040)
PASS strings (exit 0, 9 lines, cycles=20989 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=251356 instret=92357)
PASS jit (exit 42, 1 lines, cycles=1499 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=6591269 instret=3216386)
PASS dhrystone (exit 0, 17 lines, cycles=506351 instret=273149)
PASS duremark (exit 0, 7 lines, cycles=1655661 instret=941149)
PASS ecall (exit 0, 8 lines, cycles=8492 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=63222 instret=31550)
PASS hazards (exit 0, 1 lines, cycles=894 instret=504)
PASS perf (exit 0, 4 lines, cycles=29097 instret=12956)
PASS quiz-arith (exit 0, 7 lines, cycles=6742135 instret=3287199)
PASS quiz-sine (exit 0, 5 lines, cycles=8797511 instret=4570982)
PASS quiz-nn (exit 0, 7 lines, cycles=6876421 instret=3521413)
PASS quiz-enc (exit 0, 11 lines, cycles=7959132 instret=4405068)
PASS q1timer (exit 0, 4 lines, cycles=174256 instret=37550)
PASS q3count (exit 0, 4 lines, cycles=33608 instret=14231)
PASS q3late (exit 0, 4 lines, cycles=33836 instret=14337)
PASS q2seq (exit 0, 1 lines, cycles=1968 instret=1120)
PASS q3csr (exit 0, 1 lines, cycles=1969 instret=923)
check-model (expected): PASS (25 programs, T4, rv32im_zicsr)
```

#### `make check-rv32emu VARIANT=Stall`

```text
PASS add (exit 0, a0 0, 1 lines, cycles=1273 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=790 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=455 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=3313496 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=44838 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=22088 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=20989 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=251356 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=1499 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=6591269 instret=3216386)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=506351 instret=273149)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1655661 instret=941149)
PASS hazards (exit 0, a0 0, 1 lines, cycles=894 instret=504)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=6742135 instret=3287199)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=8797511 instret=4570982)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=6876421 instret=3521413)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=7959132 instret=4405068)
PASS q2seq (exit 0, a0 0, 1 lines, cycles=1968 instret=1120)
check-model (rv32emu): PASS (18 programs, T4, rv32im_zicsr)
```

#### `make cosim-programs VARIANT=Stall`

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
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS fibonacci: 2552643 records in 3313496 cycles (760853 without a record) agree with the golden model, exit 0
[info] PASS quicksort: 25609 records in 44838 cycles (19229 without a record) agree with the golden model, exit 0
[info] PASS sb: 10040 records in 22088 cycles (12048 without a record) agree with the golden model, exit 0
[info] PASS strings: 8573 records in 20989 cycles (12416 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92357 records in 251356 cycles (158999 without a record) agree with the golden model, exit 0
[info] PASS jit: 795 records in 1499 cycles (704 without a record) agree with the golden model, exit 42
[info] PASS qrcode: 3216386 records in 6591269 cycles (3374883 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 273149 records in 506351 cycles (233202 without a record) agree with the golden model, exit 0
[info] PASS duremark: 941149 records in 1655661 cycles (714512 without a record) agree with the golden model, exit 0
[info] PASS ecall: 4753 records in 8492 cycles (3739 without a record) agree with the golden model, exit 0
[info] PASS perf: 12956 records in 29097 cycles (16141 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 31558 records in 63222 cycles (31664 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 3287199 records in 6742135 cycles (3454936 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 4570982 records in 8797511 cycles (4226529 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 3521413 records in 6876421 cycles (3355008 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4405068 records in 7959132 cycles (3554064 without a record) agree with the golden model, exit 0
```

#### `make check-uart VARIANT=Stall`

```text
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16829 instret=7274
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=12235 instret=5830
check-model (uart): PASS
```

### `VARIANT=Forward`


#### `make test-programs VARIANT=Forward`

```text
PASS add (exit 0, 1 lines, cycles=1046 instret=573)
PASS lw (exit 0, 1 lines, cycles=642 instret=358)
PASS beq (exit 0, 1 lines, cycles=377 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=2872588 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=33717 instret=25609)
PASS sb (exit 0, 11 lines, cycles=18554 instret=10040)
PASS strings (exit 0, 9 lines, cycles=17118 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=210910 instret=92357)
PASS jit (exit 42, 1 lines, cycles=1247 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=4807481 instret=3216210)
PASS dhrystone (exit 0, 17 lines, cycles=389505 instret=273127)
PASS duremark (exit 0, 7 lines, cycles=1298923 instret=941127)
PASS ecall (exit 0, 8 lines, cycles=6743 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=43780 instret=31550)
PASS hazards (exit 0, 1 lines, cycles=699 instret=504)
PASS perf (exit 0, 4 lines, cycles=23452 instret=12912)
PASS quiz-arith (exit 0, 7 lines, cycles=4624051 instret=3287221)
PASS quiz-sine (exit 0, 5 lines, cycles=6236802 instret=4570960)
PASS quiz-nn (exit 0, 7 lines, cycles=4662293 instret=3521391)
PASS quiz-enc (exit 0, 11 lines, cycles=5611664 instret=4405068)
PASS q1timer (exit 0, 4 lines, cycles=151809 instret=37550)
PASS q3count (exit 0, 4 lines, cycles=25781 instret=14165)
PASS q3late (exit 0, 4 lines, cycles=25937 instret=14271)
PASS q2seq (exit 0, 1 lines, cycles=1771 instret=1120)
PASS q3csr (exit 0, 1 lines, cycles=1774 instret=923)
check-model (expected): PASS (25 programs, T4, rv32im_zicsr)
```

#### `make check-rv32emu VARIANT=Forward`

```text
PASS add (exit 0, a0 0, 1 lines, cycles=1046 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=642 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=377 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2872588 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=33717 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=18554 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=17118 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=210910 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=1247 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=4807481 instret=3216210)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=389505 instret=273127)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1298923 instret=941127)
PASS hazards (exit 0, a0 0, 1 lines, cycles=699 instret=504)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=4624051 instret=3287221)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=6236802 instret=4570960)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=4662293 instret=3521391)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=5611664 instret=4405068)
PASS q2seq (exit 0, a0 0, 1 lines, cycles=1771 instret=1120)
check-model (rv32emu): PASS (18 programs, T4, rv32im_zicsr)
```

#### `make cosim-programs VARIANT=Forward`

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
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS fibonacci: 2552643 records in 2872588 cycles (319945 without a record) agree with the golden model, exit 0
[info] PASS quicksort: 25609 records in 33717 cycles (8108 without a record) agree with the golden model, exit 0
[info] PASS sb: 10040 records in 18554 cycles (8514 without a record) agree with the golden model, exit 0
[info] PASS strings: 8573 records in 17118 cycles (8545 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92357 records in 210910 cycles (118553 without a record) agree with the golden model, exit 0
[info] PASS jit: 795 records in 1247 cycles (452 without a record) agree with the golden model, exit 42
[info] PASS qrcode: 3216210 records in 4807481 cycles (1591271 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 273127 records in 389505 cycles (116378 without a record) agree with the golden model, exit 0
[info] PASS duremark: 941127 records in 1298923 cycles (357796 without a record) agree with the golden model, exit 0
[info] PASS ecall: 4753 records in 6743 cycles (1990 without a record) agree with the golden model, exit 0
[info] PASS perf: 12912 records in 23452 cycles (10540 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 31558 records in 43780 cycles (12222 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 3287221 records in 4624051 cycles (1336830 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 4570960 records in 6236802 cycles (1665842 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 3521391 records in 4662293 cycles (1140902 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4405068 records in 5611664 cycles (1206596 without a record) agree with the golden model, exit 0
```

#### `make check-uart VARIANT=Forward`

```text
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16788 instret=11719
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=12063 instret=8440
check-model (uart): PASS
```

### `VARIANT=EarlyBranch`


#### `make test-programs VARIANT=EarlyBranch`

```text
PASS add (exit 0, 1 lines, cycles=913 instret=573)
PASS lw (exit 0, 1 lines, cycles=564 instret=358)
PASS beq (exit 0, 1 lines, cycles=329 instret=214)
PASS fibonacci (exit 0, 6 lines, cycles=2741384 instret=2552643)
PASS quicksort (exit 0, 2 lines, cycles=31368 instret=25609)
PASS sb (exit 0, 11 lines, cycles=17482 instret=10040)
PASS strings (exit 0, 9 lines, cycles=16252 instret=8573)
PASS muldiv (exit 0, 31 lines, cycles=200319 instret=92357)
PASS jit (exit 42, 1 lines, cycles=1129 instret=795)
PASS qrcode (exit 0, 132 lines, cycles=4696591 instret=3216254)
PASS dhrystone (exit 0, 17 lines, cycles=364665 instret=273127)
PASS duremark (exit 0, 7 lines, cycles=1258425 instret=941149)
PASS ecall (exit 0, 8 lines, cycles=6481 instret=4745)
PASS irqtrap (exit 0, 4 lines, cycles=40247 instret=31550)
PASS hazards (exit 0, 1 lines, cycles=650 instret=504)
PASS perf (exit 0, 4 lines, cycles=21776 instret=12912)
PASS quiz-arith (exit 0, 7 lines, cycles=4537273 instret=3287199)
PASS quiz-sine (exit 0, 5 lines, cycles=6039074 instret=4570960)
PASS quiz-nn (exit 0, 7 lines, cycles=4517476 instret=3521391)
PASS quiz-enc (exit 0, 11 lines, cycles=5391757 instret=4405068)
PASS q1timer (exit 0, 4 lines, cycles=148332 instret=37550)
PASS q3count (exit 0, 4 lines, cycles=24062 instret=14165)
PASS q3late (exit 0, 4 lines, cycles=24202 instret=14271)
PASS q2seq (exit 0, 1 lines, cycles=1505 instret=1120)
PASS q3csr (exit 0, 1 lines, cycles=1608 instret=923)
check-model (expected): PASS (25 programs, T4, rv32im_zicsr)
```

#### `make check-rv32emu VARIANT=EarlyBranch`

```text
PASS add (exit 0, a0 0, 1 lines, cycles=913 instret=573)
PASS lw (exit 0, a0 0, 1 lines, cycles=564 instret=358)
PASS beq (exit 0, a0 0, 1 lines, cycles=329 instret=214)
PASS fibonacci (exit 0, a0 0, 6 lines, cycles=2741384 instret=2552643)
PASS quicksort (exit 0, a0 0, 2 lines, cycles=31368 instret=25609)
PASS sb (exit 0, a0 0, 11 lines, cycles=17482 instret=10040)
PASS strings (exit 0, a0 0, 9 lines, cycles=16252 instret=8573)
PASS muldiv (exit 0, a0 0, 31 lines, cycles=200319 instret=92357)
PASS jit (exit 42, a0 42, 1 lines, cycles=1129 instret=795)
PASS qrcode (exit 0, a0 0, 132 lines, cycles=4696591 instret=3216254)
PASS dhrystone (exit 0, a0 0, 17 lines, cycles=364665 instret=273127)
PASS duremark (exit 0, a0 0, 7 lines, cycles=1258425 instret=941149)
PASS hazards (exit 0, a0 0, 1 lines, cycles=650 instret=504)
PASS quiz-arith (exit 0, a0 0, 7 lines, cycles=4537273 instret=3287199)
PASS quiz-sine (exit 0, a0 0, 5 lines, cycles=6039074 instret=4570960)
PASS quiz-nn (exit 0, a0 0, 7 lines, cycles=4517476 instret=3521391)
PASS quiz-enc (exit 0, a0 0, 11 lines, cycles=5391757 instret=4405068)
PASS q2seq (exit 0, a0 0, 1 lines, cycles=1505 instret=1120)
check-model (rv32emu): PASS (18 programs, T4, rv32im_zicsr)
```

#### `make cosim-programs VARIANT=EarlyBranch`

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
  RUN      quiz-arith (+retire-log)
  RUN      quiz-sine (+retire-log)
  RUN      quiz-nn (+retire-log)
  RUN      quiz-enc (+retire-log)
[info] PASS fibonacci: 2552643 records in 2741384 cycles (188741 without a record) agree with the golden model, exit 0
[info] PASS quicksort: 25609 records in 31368 cycles (5759 without a record) agree with the golden model, exit 0
[info] PASS sb: 10040 records in 17482 cycles (7442 without a record) agree with the golden model, exit 0
[info] PASS strings: 8573 records in 16252 cycles (7679 without a record) agree with the golden model, exit 0
[info] PASS muldiv: 92357 records in 200319 cycles (107962 without a record) agree with the golden model, exit 0
[info] PASS jit: 795 records in 1129 cycles (334 without a record) agree with the golden model, exit 42
[info] PASS qrcode: 3216254 records in 4696591 cycles (1480337 without a record) agree with the golden model, exit 0
[info] PASS dhrystone: 273127 records in 364665 cycles (91538 without a record) agree with the golden model, exit 0
[info] PASS duremark: 941149 records in 1258425 cycles (317276 without a record) agree with the golden model, exit 0
[info] PASS ecall: 4753 records in 6481 cycles (1728 without a record) agree with the golden model, exit 0
[info] PASS perf: 12912 records in 21776 cycles (8864 without a record) agree with the golden model, exit 0
[info] PASS irqtrap: 31558 records in 40247 cycles (8689 without a record) agree with the golden model, exit 0
[info] PASS quiz-arith: 3287199 records in 4537273 cycles (1250074 without a record) agree with the golden model, exit 0
[info] PASS quiz-sine: 4570960 records in 6039074 cycles (1468114 without a record) agree with the golden model, exit 0
[info] PASS quiz-nn: 3521391 records in 4517476 cycles (996085 without a record) agree with the golden model, exit 0
[info] PASS quiz-enc: 4405068 records in 5391757 cycles (986689 without a record) agree with the golden model, exit 0
```

#### `make check-uart VARIANT=EarlyBranch`

```text
PASS uart (console on the UART): 62 bytes echoed in order, cycles=16772 instret=12895
PASS uart (console on PUTC): 62 bytes echoed in order, cycles=11986 instret=9205
check-model (uart): PASS
```

## 2. ACT4 summaries


### `build/act4/run/mycpu-t4-stall/summary.log` (`make act4 VARIANT=Stall`: `PASS: 101 tests in 10 suites`)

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

### `build/act4/run/mycpu-t4-forward/summary.log` (`make act4 VARIANT=Forward`: `PASS: 101 tests in 10 suites`)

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

### `build/act4/run/mycpu-t4-earlybranch/summary.log` (`make act4 VARIANT=EarlyBranch`: `PASS: 101 tests in 10 suites`)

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

`build/bench/t4.csv` from `make bench`:

```text
task,variant,arch,benchmark,cycles,instret,cpi,score,score_unit,run_cycles,run_instret,run_cpi,exit,hpm_cycles,hpm_instret,hpm1,hpm2,hpm3,hpm4,hpm5,hpm6,hpm7,hpm8
T4,Stall,rv32i_zicsr,dhrystone,454039,244520,1.857,626,DMIPS/MHz*1000,522693,284053,1.840,0,454087,244541,0,43509,0,122500,87018,0,0,28
T4,Stall,rv32i_zicsr,duremark,3558041,1909832,1.863,5621,DureMark/MHz*1000,3631057,1949554,1.863,0,3558273,1909846,0,396716,0,854943,793432,0,0,52
T4,Stall,rv32i_zicsr,qrcode-table-L,1902071,1071305,1.775,-,-,9942339,5604636,1.774,0,1902093,1071321,0,194121,0,442496,388242,0,0,34
T4,Stall,rv32i_zicsr,qrcode-table-M,1882481,1061124,1.774,-,-,9942339,5604636,1.774,0,1882503,1061140,0,189879,0,441571,379758,0,0,34
T4,Stall,rv32i_zicsr,qrcode-table-Q,2575232,1455942,1.769,-,-,9942339,5604636,1.774,0,2575254,1455958,0,266083,0,587096,532166,0,0,34
T4,Stall,rv32i_zicsr,qrcode-table-H,3320230,1881629,1.765,-,-,9942339,5604636,1.774,0,3320252,1881645,0,348306,0,741961,696612,0,0,34
T4,Stall,rv32i_zicsr,qrcode-bitwise-L,2024506,1136195,1.782,-,-,10652639,5986567,1.779,0,2024528,1136211,0,204077,0,480129,408154,0,0,34
T4,Stall,rv32i_zicsr,qrcode-bitwise-M,2084065,1170095,1.781,-,-,10652639,5986567,1.779,0,2084087,1170111,0,206324,0,501294,412648,0,0,34
T4,Stall,rv32i_zicsr,qrcode-bitwise-Q,2798978,1576474,1.775,-,-,10652639,5986567,1.779,0,2799000,1576490,0,284323,0,653830,568646,0,0,34
T4,Stall,rv32i_zicsr,qrcode-bitwise-H,3487523,1972502,1.768,-,-,10652639,5986567,1.779,0,3487545,1972518,0,361340,0,792313,722680,0,0,34
T4,Stall,rv32im_zicsr,dhrystone,449539,243020,1.850,633,DMIPS/MHz*1000,506351,273149,1.854,0,449587,243041,0,43509,0,119500,87018,0,0,28
T4,Stall,rv32im_zicsr,duremark,1610536,921133,1.748,12418,DureMark/MHz*1000,1655661,941149,1.759,0,1610768,921147,0,142033,0,405503,284066,0,0,52
T4,Stall,rv32im_zicsr,qrcode-table-L,1279552,630122,2.031,-,-,6591269,3216386,2.049,0,1279574,630138,92174,83410,0,390408,166820,0,0,34
T4,Stall,rv32im_zicsr,qrcode-table-M,1292152,637716,2.026,-,-,6591269,3216386,2.049,0,1292174,637732,92548,83770,0,394320,167540,0,0,34
T4,Stall,rv32im_zicsr,qrcode-table-Q,1690946,825486,2.048,-,-,6591269,3216386,2.049,0,1690968,825502,133824,108706,0,514196,217412,0,0,34
T4,Stall,rv32im_zicsr,qrcode-table-H,2110318,1023198,2.062,-,-,6591269,3216386,2.049,0,2110340,1023214,176936,134044,0,642068,268088,0,0,34
T4,Stall,rv32im_zicsr,qrcode-bitwise-L,1402009,695003,2.017,-,-,7301448,3598204,2.029,0,1402031,695019,92174,93366,0,428072,186732,0,0,34
T4,Stall,rv32im_zicsr,qrcode-bitwise-M,1493758,746678,2.001,-,-,7301448,3598204,2.029,0,1493780,746694,92548,100215,0,454074,200430,0,0,34
T4,Stall,rv32im_zicsr,qrcode-bitwise-Q,1914722,946013,2.024,-,-,7301448,3598204,2.029,0,1914744,946029,133824,126946,0,580965,253892,0,0,34
T4,Stall,rv32im_zicsr,qrcode-bitwise-H,2277658,1114075,2.044,-,-,7301448,3598204,2.029,0,2277680,1114091,176936,147078,0,692463,294156,0,0,34
T4,Forward,rv32i_zicsr,dhrystone,343039,244520,1.403,829,DMIPS/MHz*1000,400804,283690,1.413,0,343087,244541,0,43509,0,11500,87018,0,0,28
T4,Forward,rv32i_zicsr,duremark,2762524,1909832,1.446,7239,DureMark/MHz*1000,2819856,1949017,1.447,0,2762713,1909846,0,396716,0,59383,793432,0,0,52
T4,Forward,rv32i_zicsr,qrcode-table-L,1499416,1071305,1.400,-,-,7860718,5602776,1.403,0,1499438,1071321,0,194121,0,39841,388242,0,0,34
T4,Forward,rv32i_zicsr,qrcode-table-M,1480995,1061124,1.396,-,-,7860718,5602776,1.403,0,1481017,1061140,0,189879,0,40085,379758,0,0,34
T4,Forward,rv32i_zicsr,qrcode-table-Q,2039842,1455942,1.401,-,-,7860718,5602776,1.403,0,2039864,1455958,0,266083,0,51706,532166,0,0,34
T4,Forward,rv32i_zicsr,qrcode-table-H,2641212,1881629,1.404,-,-,7860718,5602776,1.403,0,2641234,1881645,0,348306,0,62943,696612,0,0,34
T4,Forward,rv32i_zicsr,qrcode-bitwise-L,1583258,1136195,1.393,-,-,8351648,5984763,1.395,0,1583280,1136211,0,204077,0,38881,408154,0,0,34
T4,Forward,rv32i_zicsr,qrcode-bitwise-M,1621335,1170095,1.386,-,-,8351648,5984763,1.395,0,1621357,1170111,0,206324,0,38564,412648,0,0,34
T4,Forward,rv32i_zicsr,qrcode-bitwise-Q,2195229,1576474,1.392,-,-,8351648,5984763,1.395,0,2195251,1576490,0,284323,0,50081,568646,0,0,34
T4,Forward,rv32i_zicsr,qrcode-bitwise-H,2756866,1972502,1.398,-,-,8351648,5984763,1.395,0,2756888,1972518,0,361340,0,61656,722680,0,0,34
T4,Forward,rv32im_zicsr,dhrystone,341539,243020,1.405,833,DMIPS/MHz*1000,389505,273127,1.426,0,341587,243041,0,43509,0,11500,87018,0,0,28
T4,Forward,rv32im_zicsr,duremark,1264259,921133,1.373,15819,DureMark/MHz*1000,1298923,941127,1.380,0,1264448,921147,0,142033,0,59183,284066,0,0,52
T4,Forward,rv32im_zicsr,qrcode-table-L,932478,630122,1.480,-,-,4807481,3216210,1.495,0,932500,630138,92174,83410,0,43334,166820,0,0,34
T4,Forward,rv32im_zicsr,qrcode-table-M,941057,637716,1.476,-,-,4807481,3216210,1.495,0,941079,637732,92548,83770,0,43225,167540,0,0,34
T4,Forward,rv32im_zicsr,qrcode-table-Q,1232968,825486,1.494,-,-,4807481,3216210,1.495,0,1232990,825502,133824,108706,0,56218,217412,0,0,34
T4,Forward,rv32im_zicsr,qrcode-table-H,1537199,1023198,1.502,-,-,4807481,3216210,1.495,0,1537221,1023214,176936,134044,0,68949,268088,0,0,34
T4,Forward,rv32im_zicsr,qrcode-bitwise-L,1016310,695003,1.462,-,-,5298579,3598116,1.473,0,1016332,695019,92174,93366,0,42373,186732,0,0,34
T4,Forward,rv32im_zicsr,qrcode-bitwise-M,1081387,746678,1.448,-,-,5298579,3598116,1.473,0,1081409,746694,92548,100215,0,41703,200430,0,0,34
T4,Forward,rv32im_zicsr,qrcode-bitwise-Q,1388349,946013,1.468,-,-,5298579,3598116,1.473,0,1388371,946029,133824,126946,0,54592,253892,0,0,34
T4,Forward,rv32im_zicsr,qrcode-bitwise-H,1652856,1114075,1.484,-,-,5298579,3598116,1.473,0,1652878,1114091,176936,147078,0,67661,294156,0,0,34
T4,EarlyBranch,rv32i_zicsr,dhrystone,323038,244520,1.321,880,DMIPS/MHz*1000,373836,283666,1.318,0,323082,244541,0,43509,0,35000,43509,0,0,32
T4,EarlyBranch,rv32i_zicsr,duremark,2634056,1909832,1.379,7592,DureMark/MHz*1000,2685372,1949223,1.378,0,2634231,1909846,0,396716,0,327609,396716,0,0,60
T4,EarlyBranch,rv32i_zicsr,qrcode-table-L,1366225,1071305,1.275,-,-,7140019,5603064,1.274,0,1366246,1071321,0,194121,0,100769,194121,0,0,35
T4,EarlyBranch,rv32i_zicsr,qrcode-table-M,1351740,1061124,1.274,-,-,7140019,5603064,1.274,0,1351761,1061140,0,189879,0,100707,189879,0,0,35
T4,EarlyBranch,rv32i_zicsr,qrcode-table-Q,1853604,1455942,1.273,-,-,7140019,5603064,1.274,0,1853625,1455958,0,266083,0,131549,266083,0,0,35
T4,EarlyBranch,rv32i_zicsr,qrcode-table-H,2393417,1881629,1.272,-,-,7140019,5603064,1.274,0,2393438,1881645,0,348306,0,163452,348306,0,0,35
T4,EarlyBranch,rv32i_zicsr,qrcode-bitwise-L,1440111,1136195,1.267,-,-,7573447,5984731,1.265,0,1440132,1136211,0,204077,0,99809,204077,0,0,35
T4,EarlyBranch,rv32i_zicsr,qrcode-bitwise-M,1475635,1170095,1.261,-,-,7573447,5984731,1.265,0,1475656,1170111,0,206324,0,99186,206324,0,0,35
T4,EarlyBranch,rv32i_zicsr,qrcode-bitwise-Q,1990751,1576474,1.263,-,-,7573447,5984731,1.265,0,1990772,1576490,0,284323,0,129924,284323,0,0,35
T4,EarlyBranch,rv32i_zicsr,qrcode-bitwise-H,2496037,1972502,1.265,-,-,7573447,5984731,1.265,0,2496058,1972518,0,361340,0,162165,361340,0,0,35
T4,EarlyBranch,rv32im_zicsr,dhrystone,321538,243020,1.323,885,DMIPS/MHz*1000,364665,273127,1.335,0,321582,243041,0,43509,0,35000,43509,0,0,32
T4,EarlyBranch,rv32im_zicsr,duremark,1226074,921133,1.331,16312,DureMark/MHz*1000,1258425,941149,1.337,0,1226249,921147,0,142033,0,163009,142033,0,0,60
T4,EarlyBranch,rv32im_zicsr,qrcode-table-L,912172,630122,1.448,-,-,4696591,3216254,1.460,0,912193,630138,92174,83410,0,106436,83410,0,0,35
T4,EarlyBranch,rv32im_zicsr,qrcode-table-M,920466,637716,1.443,-,-,4696591,3216254,1.460,0,920487,637732,92548,83770,0,106402,83770,0,0,35
T4,EarlyBranch,rv32im_zicsr,qrcode-table-Q,1207806,825486,1.463,-,-,4696591,3216254,1.460,0,1207827,825502,133824,108706,0,139760,108706,0,0,35
T4,EarlyBranch,rv32im_zicsr,qrcode-table-H,1508608,1023198,1.474,-,-,4696591,3216254,1.460,0,1508629,1023214,176936,134044,0,174400,134044,0,0,35
T4,EarlyBranch,rv32im_zicsr,qrcode-bitwise-L,986040,695003,1.419,-,-,5130440,3598138,1.426,0,986061,695019,92174,93366,0,105467,93366,0,0,35
T4,EarlyBranch,rv32im_zicsr,qrcode-bitwise-M,1044343,746678,1.399,-,-,5130440,3598138,1.426,0,1044364,746694,92548,100215,0,104872,100215,0,0,35
T4,EarlyBranch,rv32im_zicsr,qrcode-bitwise-Q,1344939,946013,1.422,-,-,5130440,3598138,1.426,0,1344960,946029,133824,126946,0,138126,126946,0,0,35
T4,EarlyBranch,rv32im_zicsr,qrcode-bitwise-H,1611223,1114075,1.446,-,-,5130440,3598138,1.426,0,1611244,1114091,176936,147078,0,173104,147078,0,0,35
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

### 5.1 Exercise 4.4: serializing CSR instructions

`q3csr-Forward.log` (Q3 program on `Forward`), iterations 2 and 3; each line is prefixed with
the cycle in which the record commits (a record counts 1 cycle, `idle N` counts N):

```text
52: pc=8000006c inst=fe039ae3 next=80000060 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
54: idle 2
55: pc=80000060 inst=fff38393 next=80000064 rd=7 val=00000062 mem=- csr=- trap=- halt=0 mip=-
57: idle 2
58: pc=80000064 inst=b0002573 next=80000068 rd=10 val=00000039 mem=- csr=- trap=- halt=0 mip=-
60: idle 2
61: pc=80000068 inst=00ae0e33 next=8000006c rd=28 val=00000068 mem=- csr=- trap=- halt=0 mip=-
62: pc=8000006c inst=fe039ae3 next=80000060 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
64: idle 2
65: pc=80000060 inst=fff38393 next=80000064 rd=7 val=00000061 mem=- csr=- trap=- halt=0 mip=-
67: idle 2
68: pc=80000064 inst=b0002573 next=80000068 rd=10 val=00000043 mem=- csr=- trap=- halt=0 mip=-
70: idle 2
```

The loop is `addi t2,t2,-1; csrr a0,mcycle; add t3,t3,a0; bnez t2,loop`. One iteration, from
the `bnez` that commits in cycle 52:

- 53..54 (`idle 2`): the `bnez` is resolved in EX, so the 2 instructions fetched behind it are
  flushed: 2 flush bubbles (event 5).
- 55: `addi` commits.
- 56..57 (`idle 2`): the `csrr` is serializing: it waits in ID until EX and MEM are empty, that is
  until the `addi` has committed. The 2 bubbles it leaves are "other" (event 8).
- 58: `csrr a0, mcycle` commits; it reads `0x39`.
- 59..60 (`idle 2`): nothing younger leaves ID while the serializing `csrr` is in EX or MEM, so
  the `add` that reads `a0` waits for the `csrr` to commit, not for its data. When the `add`
  leaves ID, the `csrr` is in WB and its value reaches ID through the register file's
  write-through. These 2 cycles are "other" (event 8), not load-use stalls.
- 61: `add` commits; 62: `bnez` commits, taken.

One iteration is 10 cycles (52 to 62), and so is the difference of two consecutive `csrr mcycle`
values: `0x43 - 0x39 = 10` (cycles 58 and 68). Each `csrr` costs 4 "other" cycles, 2 before it and
2 after it.

### 5.2 Exercise 4.3: flushes and redirects

`q2seq` (Q2 program), one iteration on `Forward` and on `EarlyBranch`:

```text
## Forward
49: pc=8000006c inst=fe0394e3 next=80000054 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
51: idle 2
52: pc=80000054 inst=fff38393 next=80000058 rd=7 val=00000062 mem=- csr=- trap=- halt=0 mip=-
53: pc=80000058 inst=006305b3 next=8000005c rd=11 val=00000000 mem=- csr=- trap=- halt=0 mip=-
54: pc=8000005c inst=00000013 next=80000060 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
55: pc=80000060 inst=00000013 next=80000064 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
56: pc=80000064 inst=00058463 next=8000006c rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
58: idle 2
59: pc=8000006c inst=fe0394e3 next=80000054 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
61: idle 2
62: pc=80000054 inst=fff38393 next=80000058 rd=7 val=00000061 mem=- csr=- trap=- halt=0 mip=-
63: pc=80000058 inst=006305b3 next=8000005c rd=11 val=00000000 mem=- csr=- trap=- halt=0 mip=-
64: pc=8000005c inst=00000013 next=80000060 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
65: pc=80000060 inst=00000013 next=80000064 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
66: pc=80000064 inst=00058463 next=8000006c rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
## EarlyBranch
44: pc=8000006c inst=fe0394e3 next=80000054 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
45: idle 1
46: pc=80000054 inst=fff38393 next=80000058 rd=7 val=00000062 mem=- csr=- trap=- halt=0 mip=-
47: pc=80000058 inst=006305b3 next=8000005c rd=11 val=00000000 mem=- csr=- trap=- halt=0 mip=-
48: pc=8000005c inst=00000013 next=80000060 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
49: pc=80000060 inst=00000013 next=80000064 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
50: pc=80000064 inst=00058463 next=8000006c rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
51: idle 1
52: pc=8000006c inst=fe0394e3 next=80000054 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
53: idle 1
54: pc=80000054 inst=fff38393 next=80000058 rd=7 val=00000061 mem=- csr=- trap=- halt=0 mip=-
55: pc=80000058 inst=006305b3 next=8000005c rd=11 val=00000000 mem=- csr=- trap=- halt=0 mip=-
56: pc=8000005c inst=00000013 next=80000060 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
57: pc=80000060 inst=00000013 next=80000064 rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
58: pc=80000064 inst=00058463 next=8000006c rd=0 val=00000000 mem=- csr=- trap=- halt=0 mip=-
```

The loop is `addi t2,t2,-1; add a1,t1,t1; nop; nop; beqz a1,n; nop; n: bnez t2,loop`; `t1 = 0`,
so the `beqz` is always taken and the `nop` after it never commits.

On `Forward` (from the `bnez` that commits in cycle 49):

- 50..51 (`idle 2`): the taken `bnez` is resolved in EX; the 2 instructions fetched behind it
  (in IF and ID) are flushed: 2 bubbles.
- 52..56: `addi`, `add`, `nop`, `nop`, `beqz` commit one per cycle: the `beqz` reads `a1` three
  instructions after the `add` and does not stall.
- 57..58 (`idle 2`): the taken `beqz` is resolved in EX: 2 flushed instructions (the `nop` at
  `80000068` and the one after it).
- 59: `bnez` commits. One iteration is 10 cycles (49 to 59).

On `EarlyBranch` (from the `bnez` that commits in cycle 44):

- 45 (`idle 1`): the taken `bnez` is resolved in ID, so only the instruction in IF is flushed: 1
  bubble.
- 46..50: `addi`, `add`, `nop`, `nop`, `beqz` commit one per cycle.
- 51 (`idle 1`): the taken `beqz` is resolved in ID: 1 bubble.
- 52: `bnez` commits. One iteration is 8 cycles (44 to 52).

Resolving the branch one stage earlier halves the flush cost of every taken branch: 2 bubbles on
`Forward`, 1 on `EarlyBranch`.

## 6. Questions

Assigned parameters (`make my-params`):

```text
T4.Q1.I_WAIT  = 2
T4.Q1.D_WAIT  = 4
T4.Q1.VARIANT = Stall
T4.Q2.SEQUENCE = ALU-nop-nop-branch
T4.Q3.COUNTER = mcycle
```

Commits of the predictions and the measurements
(`git log --format='%h %ad %s' -- notes/`); each prediction was pushed before its measurement:


```text
c2c8142 2026-12-21 15:56:36 +0800 Add T4 Q3 measurement
113de5a 2026-12-21 14:24:37 +0800 Add T4 Q3 serialization program and prediction
1731749 2026-12-21 13:55:39 +0800 Add T4 Q2 measurement
3396d90 2026-12-21 13:52:19 +0800 Add T4 Q2 sequence program and prediction
5d51542 2026-12-21 12:38:36 +0800 Add T4 Q1 measurement
10eb9cb 2026-12-21 12:31:44 +0800 Add T4 Q1 prediction for wait states on Stall
```

| Question | Prediction pushed | Measurement pushed |
|---|---|---|
| Q1 | `10eb9cb` 12:31:55 | `5d51542` 12:38:46 |
| Q2 | `3396d90` 13:52:29 | `1731749` 13:55:51 |
| Q3 | `113de5a` 14:24:48 | `c2c8142` 15:57 |


### Q1. Wait states

From `notes/t4-q1.md` (prediction, then the measurement added after it):


Assigned: `I_WAIT = 2`, `D_WAIT = 4`, `VARIANT = Stall`. Benchmark: Dhrystone, `rv32im_zicsr`.

#### Facts from the run without wait states (`make sim VARIANT=Stall`, `dhry-stall.log`)

    perf: hpm cycles=449587 instret=243041 events=0,43509,0,119500,87018,0,0,28
    perf: cycles 449539, instret 243020  (CPI 1.850, as in the README table)

Counted in the retire log over the hpm region (from the start marker's
`csrw mcountinhibit, zero` to the stop marker's `csrw mcountinhibit`):
243041 instructions, 43509 taken branches and jumps (= hpm2), no trap,
**58000 RAM loads + 38503 RAM stores = 96503 RAM data accesses**, and no device access in
the region (the marker stores to SimCtrl lie outside it, and devices have no wait states).

#### hpm7 (D-side wait) from the data accesses

The data port's `WaitStates` answers a request accepted in cycle `t` in cycle `t + 4`. A load
or a store in MEM presents its access in its first cycle there, finds the buffer empty (the
previous access has been answered), and commits only with the answer, so it stays in MEM
4 cycles longer. Nothing retires in those cycles, and D-side wait has the highest priority of
the partition, so each access adds exactly 4 cycles of event 7.

The load-use stalls of `Stall` do not shrink. A consumer right behind a load waits in ID until
the load is in WB. With the wait states the load sits in MEM 4 more cycles, and the bubble
already in EX waits behind it. The second bubble still enters EX in the load's last MEM
cycle, so 2 bubbles still reach MEM (hpm4 unchanged). The 4 extra cycles are D-side waits.

    hpm7 = 4 * 96503 = 386012

#### hpm6 (I-side wait) from the redirects

The fetch unit's request accepted in cycle `t` is answered in `t + 2`. The word enters the
queue then and reaches ID in `t + 3`. On `Stall` a branch or jump redirects from EX when it
leaves EX, in cycle `r`, and the fetch unit asks for the target in `r + 1`. The older
requests in flight are answered by `r + 2`, so the target is answered in `r + 3` and is in ID
in `r + 4`. Without wait states it would be in ID in `r + 2`. ID is empty in `r + 1`
(flush bubble, as before), `r + 2` and `r + 3` (I-side waits). So each redirect adds 2 I-side
wait cycles, and the flush bubbles stay 2. The region has no trap, `mret` or `fence.i`, so the
redirects are the taken branches and jumps:

    hpm6 = 2 * hpm2 = 2 * 43509 = 87018

#### Is fetchDepth = 4 enough for I_WAIT = 2?

A request made in cycle `t` counts against `fetchDepth` (outstanding + queue entries, both
registers) in cycles `t + 1 .. t + w + 1`: in flight up to its answer in `t + w`, then one
cycle in the queue until ID takes it in `t + w + 1`. To make one request every cycle, the
`w + 1` requests made in the cycles before must leave room for one more:

    w + 1 < fetchDepth   =>   fetchDepth >= I_WAIT + 2

With `I_WAIT = 2`, 4 is exactly enough: straight-line code fetches one instruction per cycle,
and the only I-side waits are the 2 after each redirect. The check is that hpm6 is exactly
2 * hpm2. (With `I_WAIT = 3`, a depth of 4 would add I-side waits on straight-line code.)

#### Prediction

| Counter | No wait states | Predicted (I_WAIT=2, D_WAIT=4) |
|---|---:|---:|
| hpm1 divider busy | 0 | 0 |
| hpm2 taken branch or jump | 43509 | 43509 |
| hpm4 load-use stall | 119500 | 119500 |
| hpm5 flush bubble | 87018 | 87018 |
| hpm6 I-side wait | 0 | **87018** |
| hpm7 D-side wait | 0 | **386012** |
| hpm8 other | 28 | 28 |
| hpm cycles | 449587 | **922617** |
| hpm instret | 243041 | 243041 |

Dhrystone's own `cycles` (a region 21 instructions shorter) grows by the same amount, less 4
for each access and 2 for each taken jump among those 21 instructions:
`cycles <= 449539 + 473030 = 922569`, and

    CPI = 922569 / 243020 = 3.796   (from 1.850: +0.358 fetch, +1.588 data)

#### Measurement (added after the prediction commit 10eb9cb)

`make bench-one I_WAIT=2 D_WAIT=4 VARIANT=Stall BENCH_OUT=../build/q1.csv`, Dhrystone:

| Counter | Predicted | Measured |
|---|---:|---:|
| hpm2 | 43509 | 43509 |
| hpm4 load-use stall | 119500 | **118000** |
| hpm5 flush bubble | 87018 | 87018 |
| hpm6 I-side wait | 87018 | 87018 |
| hpm7 D-side wait | 386012 | 386012 |
| hpm8 other | 28 | 28 |
| hpm cycles | 922617 | **921117** |
| CPI (cycles 921057 / 243020) | 3.796 | **3.790** |

hpm6 = 2 * hpm2 and hpm7 = 4 * 96503 exactly. hpm6 = 2 * hpm2 holds in all ten rows, so
fetchDepth = 4 is enough for I_WAIT = 2 (needs I_WAIT + 2).

The one difference: hpm4 is 1500 lower = 3 per pass * 500 passes. Comparing the two retire
logs record by record finds three places, each a load, then a RAM access, then a consumer of
the load at distance 2:

    8000046c: lw a4,0(a2);  lw a1,-2020(gp);  sw a4,0(a0)
    80000690: lw a5,0(s0);  sw a4,12(s0);     sw a5,0(a5)
    80000758: lw a2,0(s0);  lw s0,24(sp);     lw a0,12(a2)

On Stall the consumer waits in ID until the load is in WB, which puts 1 load-use bubble into
EX. With wait states, the middle access enters MEM as the load enters WB and waits there 4
cycles, so the bubble cannot move on. `ex_free = !ex.valid || (ex_done && mem_free)`
treats an EX that holds a bubble as free. The consumer, no longer stalled, leaves ID and
replaces the bubble. The bubble never reaches MEM and is not counted: 1 cycle less per place.

### Q2. One hazard, three variants

From `notes/t4-q2.md` (prediction, then the measurement added after it):


Assigned sequence (`T4.Q2.SEQUENCE`): `add a1, t1, t1; nop; nop; beq a1, zero, n`.
Program: `software/programs/q2seq/main.S` (`q2seq user T4`), 100 iterations of

```text
80000054 <loop>: addi t2, t2, -1
80000058:        add  a1, t1, t1        # producer
8000005c:        nop
80000060:        nop
80000064:        beqz a1, 8000006c <n>  # consumer, distance 3; t1 = 0, so always taken
80000068:        nop                    # never runs
8000006c <n>:    bnez t2, 80000054      # taken 99 times; t2 written 5 instructions earlier
```

#### Stall cycles of the sequence

The branch is 3 instructions behind its producer. If the `add` is in ID in cycle `t`, it is in
EX in `t+1`, MEM in `t+2` and WB in `t+3`, and the `beqz` reaches ID in `t+3`.

- `Stall` needs the operand in ID and waits until the producer is in WB. The producer is in WB
  in `t+3`, and WB writes the register file before ID reads it (write-through): **0**.
- `Forward` needs it in EX, in `t+4`. The producer has left the pipeline, and the value comes
  from the register file: **0**.
- `EarlyBranch` needs it in ID in `t+3`, through the same write-through: **0**.

(One instruction closer, "ALU, nop, branch", costs `Stall` 1 cycle; at distance 3 nothing
waits on any variant.) The loop's own `bnez t2` is 5 instructions behind `addi t2`: 0 too.

#### Flush cycles

A taken branch costs 2 flush bubbles where it is resolved in EX (`Stall`, `Forward`), and 1
where it is resolved in ID (`EarlyBranch`). In each iteration the `beqz` is taken, and the
`bnez` is taken in iterations 1..99.

#### Prediction

| Per iteration | Stall | Forward | EarlyBranch |
|---|---:|---:|---:|
| load-use stall of the sequence | 0 | 0 | 0 |
| `idle` before `n: bnez` (after the taken `beqz`) | 2 | 2 | 1 |
| `idle` before `addi` (after the taken `bnez`) | 2 | 2 | 1 |
| cycles per iteration (6 instructions + idle) | 10 | 10 | 8 |

Over the loop: 600 instructions, 100 + 99 = 199 taken branches, so 998 cycles on `Stall` and
`Forward` (398 flush cycles) and 799 on `EarlyBranch` (199), with no load-use stall anywhere.
The retire log (`+retire-log`) shows this as `idle 2` / `idle 2` / `idle 1` before each `bnez`
and each `addi` of the loop, and no `idle` line between the `add` and the `beqz`.

#### Measurement (added after the prediction commit 3396d90)

`make sim VARIANT=<v> ELF=../build/sw/mycpu/rv32im_zicsr/q2seq.elf SIM_ARGS=+retire-log=q2seq-<v>.log`,
idle cycles before each loop instruction (100 iterations):

| Before | Stall | Forward | EarlyBranch |
|---|---|---|---|
| addi | 2 x100 | 0 x1, 2 x99 | 0 x1, 1 x99 |
| add, nop, nop, beqz | 0 | 0 | 0 |
| bnez | 2 x100 | 2 x100 | 1 x100 |
| loop cycles | 1000 | 998 | 799 |

The sequence has no stall on any variant, and the flush cycles are as predicted.
One difference, on `Stall` only: 2 more cycles, before the first `addi`. They come from the
loop's entry, not from the sequence. `li t2, 100` just before `addi t2, t2, -1` is an
ALU-ALU pair at distance 1: 2 cycles on `Stall`, 0 on the others (hazard table). The other
two variants show 0 before the first `addi`.


#### The sequence in a waveform

```text
make sim VARIANT=Stall ELF=../build/sw/mycpu/rv32im_zicsr/q2seq.elf SIM_ARGS="+trace=q2seq.fst"
```

![q2seq on Stall: the loop entry and the first iteration](UPLOAD-TO-HACKMD-AND-REPLACE.png)

Signals: `fetch_io_deq_bits_pc_probe` (the word that enters ID), `ex_bits_pc`, `mem_bits_pc`,
`io_retire_bits_pc`, `clock`, `hazard_io_stall_probe`, `ex_valid`, `mem_valid`. One clock cycle is
2 ps.

- At the loop entry, `addi t2,t2,-1` (`80000054`) is in ID right behind `li t2,100`
  (`80000050`), which writes `t2`. On `Stall` the `addi` waits in ID until the `li` is in WB:
  `hazard_io_stall_probe` is 1 for 2 cycles, and `ex_valid` and then `mem_valid` show the 2
  bubbles that the stall inserts. These are the 2 extra cycles before the first `addi` in the
  measurement; they come from the entry, not from the sequence.
- The sequence follows: `add a1,t1,t1` (`80000058`), `nop`, `nop`, `beqz a1,n` (`80000064`)
  enter EX one per cycle, and `hazard_io_stall_probe` stays 0. The `beqz` is 3 instructions
  behind the `add`, so when it is in ID the `add` is in WB and its value reaches ID through the
  write-through: no stall cycle on `Stall`, as derived.
- The `beqz` is taken and resolved in EX: `ex_valid` is 0 for the next 2 cycles (the 2
  flushed instructions), then `8000006c` (`n: bnez`) enters EX.

### Q3. Serialization

From `notes/t4-q3.md` (prediction, then the measurement added after it):


Assigned counter (`T4.Q3.COUNTER`): `mcycle`. Program `software/programs/q3csr/main.S`
(`q3csr privileged T4`), 100 iterations of

```text
80000060 <loop>: addi t2, t2, -1
80000064:        csrr a0, mcycle      # serializes
80000068:        add  t3, t3, a0      # a younger instruction that reads the csrr's result
8000006c:        bnez t2, 80000060    # t2 written 3 instructions earlier: no stall
```

#### The rules (my `CPU.scala`, exercise 4.4)

```scala
serial_wait   := serializing && (ex.valid || mem.valid)
behind_serial := (ex.valid && e.serializing) || (mem.valid && mm.serializing)
// the bubble ID makes then is "other", not a load-use stall:
Mux(hazard.io.stall && !serial_wait && !behind_serial, LoadUseStall, Other)
```

A `csrr` leaves ID only when EX and MEM hold no instruction. No instruction leaves ID while a
serializing one is in EX or MEM, that is, until it has committed.

#### One iteration on Forward (the bnez of the previous iteration in EX in cycle t)

| Cycle | ID | EX | MEM | |
|---|---|---|---|---|
| t+2 | addi | bubble | bubble | target, after 2 flush bubbles |
| t+3 | csrr (waits) | addi | bubble | `serial_wait` |
| t+4 | csrr (waits) | bubble | addi | `serial_wait` |
| t+5 | csrr leaves | bubble | bubble | EX and MEM empty |
| t+6 | add (waits) | csrr | bubble | `behind_serial` |
| t+7 | add (waits) | bubble | csrr (commits) | `behind_serial` |
| t+8 | add leaves | bubble | bubble | csrr in WB: value written through to ID |
| t+9 | bnez | add | bubble | |
| t+10 | (flushed) | bnez (taken) | add | next iteration: t + 10 |

Commits: addi in t+4, csrr in t+7, add in t+10, bnez in t+11. Lost cycles per iteration:
2 before the csrr and 2 before the add (serialization, event 8 "other"), and 2 before the next
addi (flush, event 5).

- **Stall**: the same. The add's operand comes from the csrr, which is in WB when the add
  leaves ID, so the write-through gives it, and the bnez is 3 behind the addi: no data stall.
  Its branch resolves in EX: 2 flush bubbles. **10 cycles**.
- **Forward**: **10 cycles** (above).
- **EarlyBranch**: the bnez resolves in ID, 1 flush bubble. **9 cycles**.

#### Prediction

| | Stall | Forward | EarlyBranch |
|---|---:|---:|---:|
| cycles per iteration (4 instructions) | 10 | 10 | 9 |
| **CPI of the loop** | **2.50** | **2.50** | **2.25** |
| `idle` before csrr | 2 | 2 | 2 |
| `idle` before add | 2 | 2 | 2 |
| `idle` before bnez | 0 | 0 | 0 |
| `idle` before addi | 2 | 2 | 1 |
| difference of two consecutive `csrr mcycle` values | 10 | 10 | 9 |

(For iterations 2..100; the first one starts after the `nop`s, not after a taken `bnez`.)

**The "other" cycles of each csrr: 4.** 2 before it: the csrr waits in ID until the
instructions ahead of it (the addi) have committed. 2 after it: nothing younger leaves ID until
the csrr has committed in MEM. A csrr makes the pipeline hold one instruction from ID to WB, as
a non-pipelined core would.

**What the add, which reads the csrr's result, waits for:** the csrr's commit
(`behind_serial`), not its data. The CSR's old value exists only in MEM (a "late" value,
forwarded from MEM/WB only, like a load's). But serialization already keeps the add in ID until
the csrr has left MEM, and by then the value is in WB and reaches ID through the write-through.
The hazard unit never has to hold the add. Those cycles would be lost to serialization anyway,
so they count as "other" (event 8), not as load-use stalls (event 4). A load does not
serialize, so its consumer behind it does wait on the data: load-use, 1 cycle on Forward.

#### Measurement (added after the prediction commit 113de5a)

`for v in Stall Forward EarlyBranch; do make sim VARIANT=$v ELF=../build/sw/mycpu/rv32im_zicsr/q3csr.elf SIM_ARGS=+retire-log=q3csr-$v.log; done`

| | Stall | Forward | EarlyBranch |
|---|---:|---:|---:|
| whole run (`cycles` / `instret`) | 1969 / 923 | 1774 / 923 | 1608 / 923 |
| difference of two consecutive `csrr mcycle` values | 10 (99 times) | 10 (99 times) | 9 (99 times) |
| CPI of the loop | 2.50 | 2.50 | 2.25 |
| `idle` before addi (iterations 2..100) | 2 | 2 | 1 |
| `idle` before csrr | 2 | 2 | 2 |
| `idle` before add | 2 | 2 | 2 |
| `idle` before bnez | 0 | 0 | 0 |

The first addi has no `idle` before it on every variant. As predicted.
