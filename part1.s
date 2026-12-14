.global _start
.text

_start:
    la s2, LIST # List, Loads the address
    addi s10, zero, 0 # Sum, s10 = 0
    addi s11, zero, 0 # Count, s11 = 0

    addi t1, zero, -1       # t1 = -1, end-of-list marker
LOOP:
    lw   t0, 0(s2)          # t0 = current list item
    beq  t0, t1, DONE       # if t0 == -1, then we stop
    add  s10, s10, t0       # sum += item
    addi s11, s11, 1        # count += 1
    addi s2, s2, 4          # move pointer to next word (4 bytes)
    j    LOOP
DONE:

END: j END

.global LIST
.data
LIST:
.word 1, 2, 3, 5, 0xA, -1