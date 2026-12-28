SCREEN 13: g = 2: xz = 1
DIM a(1500)
DIM B(1500)
COLOR 188: LOCATE 1, 1: PRINT "Kreuzer"
GET (1, 0)-(56, 8), a
COLOR 189
LOCATE 1, 1: PRINT "Industries/"
GET (1, 0)-(88, 8), B
CLS
LOCATE 1, 1: PRINT "Loading"
GOTO 3
3 FOR i = 1 TO 62
PALETTE i, i
NEXT i
FOR i = 1 TO 62
PALETTE i + 62, i * 65536
NEXT i
FOR i = 1 TO 62
PALETTE i + 124, i * 256
NEXT i
FOR i = 1 TO 62
PALETTE i + 190, i + i * 256 + i * 65536
NEXT i
CLS
FOR i = 1 TO 61: z = i * 2: x = i
LINE (0 + z, 0 + x)-(320 - z, 200 - x), 252 - i, BF
NEXT i
GOTO 5
FOR i = 1 TO 62
CIRCLE (156, 64), 63 - i, i + 62: PAINT (156, 64), i + 62, i + 62
NEXT i
FOR i = 1 TO 62
CIRCLE (76, 124), 63 - i, i: PAINT (76, 124), i, i
NEXT i
FOR i = 1 TO 62
CIRCLE (246, 124), 63 - i, i + 124: PAINT (246, 124), i + 124, i + 124
NEXT i
FOR i = 1 TO 130 STEP 3
PUT (i, 30), a, XOR: FOR d = 1 TO 150: NEXT d
PUT (i, 30), a, XOR
NEXT i: PUT (i, 30), a, XOR
FOR i = 230 TO 119 STEP -3
PUT (i, 42), B, XOR: FOR d = 1 TO 150: NEXT d
PUT (i, 42), B, XOR
NEXT i: PUT (i, 42), B, XOR
FOR i = 1 TO 62
COLOR i
LOCATE 11, 17: PRINT "Presents"
FOR d = 1 TO 150: NEXT d
NEXT i
5 xz = xz * 1.05
i = i + INT(xz)
IF i > 62 THEN xz = 1: i = 2
z = i - 1
PALETTE i + INT(xz) + 190, i
PALETTE i + 190, z + z * 256 + z * 65536
g = g + 1: GOTO 5
