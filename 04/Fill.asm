// Keyboard address
@KBD
D=A
@kaddress
M=D


(LOOP)
    // address starts from SCREEN address
    @SCREEN
    D=A
    @address
    M=D

    // if key == 0
    @KBD
    D=M
    @WHITE
    D;JEQ

    (BLACK)
        // If address == KBD add, then STOP
        @address
        D=M
        @kaddress
        D=D-M
        @LOOP
        D;JEQ

        @address
        A=M
        M=-1

        @address
        M=M+1

        @BLACK
        0;JMP

    (WHITE)
        // If address == KBD add, then STOP
        @address
        D=M
        @kaddress
        D=D-M
        @LOOP
        D;JEQ

        @address
        A=M
        M=0

        @address
        M=M+1

        @WHITE
        0;JMP