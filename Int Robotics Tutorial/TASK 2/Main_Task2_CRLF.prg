Integer Tokens
Integer Blocks
Integer StackCount
Integer NextPart
Integer StackID

Double TokenHeight
Double BlockHeight
Double StackHeight
Double OffsetX
Double OffsetY

Function main

    Motor On
    Power High
    Speed 30
    Accel 30, 30
    SpeedS 500
    AccelS 5000
    Tool 1

    Tokens = 4
    Blocks = 4

    TokenHeight = 6.0
    BlockHeight = 6.0

    StackCount = 0
    StackHeight = 0.0

    NextPart = 1

    Print "TASK 2 - MIXED STACKING STARTED"
    Print "Tokens loaded: 5"
    Print "Blocks loaded: 5"

    Go Retract_Safe

    For StackID = 0 To 9

        If NextPart = 1 Then

            If Tokens >= 0 Then
                Pick_Infeed_Token()
                Alignment_Token()
                Place_Stack_Token()
                Tokens = Tokens - 1
                Print "Remaining Token feeder levels: ", Tokens + 1
            EndIf

            NextPart = 2

        Else

            If Blocks >= 0 Then
                Pick_Infeed_Block()
                Alignment_Block()
                Place_Stack_Block()
                Blocks = Blocks - 1
                Print "Remaining Block feeder levels: ", Blocks + 1
            EndIf

            NextPart = 1

        EndIf

    Next StackID

    Go Retract_Safe

    Print "TASK 2 - STACKING COMPLETED"
    Print "Total parts stacked: ", StackCount
    Print "Tokens remaining: 0"
    Print "Blocks remaining: 0"

Fend


Function Pick_Infeed_Token

    Print "Picking Token. Feeder level = ", Tokens

    Go Infeed_Token +Z(50 + (Tokens * TokenHeight)) CP
    Move Infeed_Token +Z(Tokens * TokenHeight)
    On 8
    Wait .5
    Move Infeed_Token +X(-1) +Z(50 + (Tokens * TokenHeight)) CP

Fend


Function Pick_Infeed_Block

    Print "Picking Block. Feeder level = ", Blocks

    Go Infeed_Block +Z(50 + (Blocks * BlockHeight)) CP
    Move Infeed_Block +Z(Blocks * BlockHeight)
    On 8
    Wait .5
    Move Infeed_Block +X(-1) +Y(1) +Z(50 + (Blocks * BlockHeight)) CP

Fend


Function Alignment_Token

    Print "Aligning Token. Feeder level = ", Tokens

    Go Align_Token +Z(20) CP
    Move Align_Token
    Off 8
    Move Align_Token +X(5)
    Move Align_Token +X(5) +Z(5) CP
    Go Align_Token +Z(5) CP
    Move Align_Token
    On 8
    Wait .5
    Move Align_Token +Z(20) CP

Fend


Function Alignment_Block

    Print "Aligning Block. Feeder level = ", Blocks

    Go Align_Block +Z(20) CP
    Move Align_Block
    Off 8
    Move Align_Block +Y(-5)
    Move Align_Block +X(5) +Y(-6) CP
    Move Align_Block +X(5) +Y(-6) +Z(5) CP
    Go Align_Block +Z(5) CP
    Move Align_Block
    On 8
    Wait .5
    Move Align_Block +Z(20) CP

Fend


Function Place_Stack_Token

    OffsetX = StackCount * 1.0
    OffsetY = StackCount * -0.7

    Print "Placing Token. Stack level = ", StackCount + 1

    Go Tray_Token +X(OffsetX) +Y(OffsetY) +Z(20 + StackHeight) CP
    Move Tray_Token +X(OffsetX) +Y(OffsetY) +Z(StackHeight)
    Off 8
    Wait .5
    Move Tray_Token +X(OffsetX) +Y(OffsetY) +Z(50 + StackHeight) CP

    StackHeight = StackHeight + TokenHeight
    StackCount = StackCount + 1

Fend


Function Place_Stack_Block

    OffsetX = StackCount * 1.0
    OffsetY = StackCount * -0.7

    Print "Placing Block. Stack level = ", StackCount + 1

    Go Tray_Block +X(-32.865 + OffsetX) +Y(-2.207 + OffsetY) +Z(20 + StackHeight) CP
    Move Tray_Block +X(-32.865 + OffsetX) +Y(-2.207 + OffsetY) +Z(StackHeight)
    Off 8
    Wait .5
    Move Tray_Block +X(-32.865 + OffsetX) +Y(-2.207 + OffsetY) +Z(50 + StackHeight) CP

    StackHeight = StackHeight + BlockHeight
    StackCount = StackCount + 1

Fend
