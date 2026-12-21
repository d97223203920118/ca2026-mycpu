// SPDX-License-Identifier: MIT
// Q3 counter experiment (T3-04, T3-06): measure an independent C function
// with a loop, data-dependent divisions, branches and memory accesses. The
// counter setup is the same as the supplied perf program: event n is counted
// by mhpmcounter<n + 2>; all counters are frozen, zeroed, released for the
// loop and frozen again, so mcycle - minstret can be checked against the
// partition events (1, 4, 5, 6, 7, 8) exactly.
//
// The counts depend on the core and are printed on perf: lines; what the other
// lines say holds on every core from T3 on.
//
// Class privileged: the machine-mode counters and mcountinhibit, MyCPU with
// Zicsr only.

#include <mmio.h>
#include <stdint.h>
#include <stdio.h>

// Every program is built for every ARCH (also without Zicsr, where this one is
// never run): its CSR instructions are assembled with Zicsr enabled locally.
#define ZICSR_ON ".option push\n.option arch, +zicsr\n"
#define ZICSR_OFF "\n.option pop"

#define CSRR(csr)                                                         \
    ({                                                                    \
        uint32_t v_;                                                      \
        __asm__ volatile(ZICSR_ON "csrr %0, " #csr ZICSR_OFF : "=r"(v_)); \
        v_;                                                               \
    })
#define CSRW(csr, v) \
    __asm__ volatile(ZICSR_ON "csrw " #csr ", %0" ZICSR_OFF : : "r"(v))

#define INHIBIT_ALL 0x7fdu  // CY, IR, HPM3..HPM10

static const char *const names[8] = {
    "divider busy", "taken branch or jump", "trap taken",  "load-use stall",
    "flush bubble", "I-side wait",          "D-side wait", "other",
};

static volatile uint32_t data[96];

// Divisions, branches and loads and stores: the measured work.
static uint32_t q3_work(void)
{
    uint32_t acc = 0;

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
    return acc;
}

int main(void)
{
    uint32_t c[10];

    CSRW(mcountinhibit, INHIBIT_ALL);
    CSRW(mhpmevent3, HPM_EVENT_DIVIDER_BUSY);
    CSRW(mhpmevent4, HPM_EVENT_TAKEN_BRANCH);
    CSRW(mhpmevent5, HPM_EVENT_TRAP_TAKEN);
    CSRW(mhpmevent6, HPM_EVENT_LOAD_USE_STALL);
    CSRW(mhpmevent7, HPM_EVENT_FLUSH_BUBBLE);
    CSRW(mhpmevent8, HPM_EVENT_INSTRUCTION_WAIT);
    CSRW(mhpmevent9, HPM_EVENT_DATA_WAIT);
    CSRW(mhpmevent10, HPM_EVENT_OTHER);
    CSRW(mcycle, 0);
    CSRW(minstret, 0);
    CSRW(mhpmcounter3, 0);
    CSRW(mhpmcounter4, 0);
    CSRW(mhpmcounter5, 0);
    CSRW(mhpmcounter6, 0);
    CSRW(mhpmcounter7, 0);
    CSRW(mhpmcounter8, 0);
    CSRW(mhpmcounter9, 0);
    CSRW(mhpmcounter10, 0);
    CSRW(mcountinhibit, 0);

    uint32_t result = q3_work();

    // Q3 variant: the freeze moved one instruction later, after the read
    // of mcycle
    __asm__ volatile(ZICSR_ON
                     "csrr %0, mcycle\n\tcsrw mcountinhibit, %1" ZICSR_OFF
                     : "=&r"(c[0])
                     : "r"(INHIBIT_ALL));
    c[1] = CSRR(minstret);
    c[2] = CSRR(mhpmcounter3);
    c[3] = CSRR(mhpmcounter4);
    c[4] = CSRR(mhpmcounter5);
    c[5] = CSRR(mhpmcounter6);
    c[6] = CSRR(mhpmcounter7);
    c[7] = CSRR(mhpmcounter8);
    c[8] = CSRR(mhpmcounter9);
    c[9] = CSRR(mhpmcounter10);

    printf("work: %08x\n", (unsigned) result);
    printf("perf: mcycle %u\n", (unsigned) c[0]);
    printf("perf: minstret %u\n", (unsigned) c[1]);
    for (int e = 1; e <= 8; e++)
        printf("perf: event %d (%s) %u\n", e, names[e - 1],
               (unsigned) c[e + 1]);

    uint32_t partition = c[2] + c[5] + c[6] + c[7] + c[8] + c[9];
    int exact = c[0] - c[1] == partition;
    printf(
        "partition: mcycle - minstret %s the sum of events 1, 4, 5, 6, 7, 8\n",
        exact ? "equals" : "differs from");
    printf("traps in the loop: %u\n", (unsigned) c[4]);
    printf("taken branches counted: %s\n", c[3] > 64 ? "yes" : "no");
    CSRW(mcountinhibit, 0);
    return 0;  // the late freeze makes the partition differ on purpose
}
