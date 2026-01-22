@i
M=0

@acc
M=0

(LOOP)
    @i
    D=M
    @R1
    D=D-M
    @STOP
    D;JGE

    @R0
    D=M
    @acc
    M=D+M

    @i
    M=M+1

    @LOOP
    0;JMP

(STOP)
    @acc
    D=M
    @R2
    M=D

(END)
    @END
    0;JMP


