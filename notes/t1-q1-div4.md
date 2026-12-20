## First measurement: `UART_DIVIDER=22`

The first measurement was run with the UART-linked `strings.elf`:

```text
make sim UART_DIVIDER=22 \
  ELF=../build/uart/sw/mycpu/rv32i/strings.elf \
  SIM_ARGS="+retire-log=q1-div22-retire.log"
```

The measured result is:

```text
cycles=68181 instret=68181
```

Thus the measured difference is:

```text
cycles - instret = 0
```

This is consistent with the implementation: when the UART is not ready, the
core executes the polling loop, so the waiting time is spent retiring polling
instructions rather than being a hardware memory stall.

The retire log contains `4771` records whose PC is `0x8000133c`, the first
instruction of the `TX_READY` polling loop:

```text
grep -c 'pc=8000133c' q1-div22-retire.log
4771
```

This confirms that the measured run really exercised the UART polling path.

The polling count also reconstructs the measured total. The SimCtrl run has
`232*4=928` output-path instructions, so the instructions outside the output
calls are:

```text
outside = 33624 - 232*4 = 32696
```

For the UART run, each byte has nine non-polling instructions (`2+5+2`), and
each record at `0x8000133c` starts a seven-instruction polling pass. Therefore:

```text
measured cycles
  = 32696 + 232*9 + 4771*7
  = 68181
```

This agrees exactly with both counters printed by the simulator.
## Second divider: `UART_DIVIDER=4`

The first measurement is the baseline for the required second-divider
prediction. For a second run, I choose `UART_DIVIDER=4`:

```text
frame_22 = 10*22 = 220 cycles/byte
frame_4  = 10*4  = 40 cycles/byte
```

The non-waiting CPU work measured by the SimCtrl baseline plus the fixed UART
path is:

```text
C_cpu = 33624 + 232*12 = 36408 cycles
```

As a deliberately stated first-order approximation, scale only the measured
divider-dependent overhead by the frame-time ratio:

```text
W22_measured = 68181 - 36408 = 31773
W4_predicted = 31773 * (40/220) ~= 5777
C4_predicted = 36408 + 5777 = 42185 cycles
```

All waiting is polling in this implementation, so the corresponding
instruction-count prediction is:

```text
UART_DIVIDER=4: predicted cycles ~= 42185
UART_DIVIDER=4: predicted instret ~= 42185
```

This is a prediction, not a claimed measurement. After running divider 4, the
comparison should report the two signed differences separately:

```text
delta_cycles  = measured_cycles - predicted_cycles
delta_instret = measured_instret - predicted_instret
```

The expected qualitative result is that both counts decrease, because one
UART frame takes `10*4=40` cycles instead of `10*22=220` cycles. The exact
second-divider measured numbers still need to be filled from that run, while
the verified first measurement is `68181` for both counters.
