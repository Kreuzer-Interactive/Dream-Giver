SCREEN 13: j = 50: k = 50
' defines variables
DEFINT A-H
DIM b(9400)
DIM a(500): DIM c(250): DIM d(250)
DIM e(250): DIM f(250): DIM g(250)
DIM h(250)
DRAW "bm3,1c153l3d3e3c155g1l1f4"
' initiates images
GET (0, 0)-(4, 6), a: GET (0, 0)-(4, 6), b
GET (0, 0)-(4, 6), c: GET (0, 0)-(4, 6), d
GET (0, 0)-(4, 6), e: GET (0, 0)-(4, 6), f
GET (0, 0)-(4, 6), g: GET (0, 0)-(4, 6), h
CLOSE
' creates specialized palette
LOCATE 1, 1: PRINT "Figuring palette"
OPEN "256colo.pal" FOR INPUT AS #1
FOR i = 1 TO 255 STEP 1
INPUT #1, p
IF p = 0 AND i > 10 THEN i = 255
PALETTE i + 16, p
IF i > 120 AND i < 122 THEN LOCATE 1, 1: PRINT "Calculating screen"
NEXT i
CLOSE
LOCATE 1, 1: PRINT "                         "
GOSUB 10
ig = 4
q$ = "frog"
GOSUB 8
GOSUB 11
GOSUB 12
COLOR 45
LOCATE 2, 28: PRINT "The dark"
LOCATE 3, 28: PRINT "tree is "
LOCATE 4, 28: PRINT "gnarled and"
COLOR 46
LOCATE 5, 28: PRINT "twisted."
LOCATE 6, 28: PRINT "Black ochre"
LOCATE 7, 28: PRINT "oozes out"
COLOR 47
LOCATE 8, 28: PRINT "of its "
LOCATE 9, 28: PRINT "cavities"
COLOR 143
LOCATE 20, 2: PRINT "Pure malovelence"
LOCATE 21, 2: PRINT "Eminates from the old"
COLOR 144
LOCATE 22, 2: PRINT "House. Lightning "
LOCATE 23, 2: PRINT "flashes hauntingly in"
COLOR 145
LOCATE 24, 2: PRINT "the dark sky.";
GOSUB 13
7 a$ = INKEY$: IF a$ = "" THEN 7
GOTO 15
890 ' Loads screen's push/open/use/look
CLOSE
OPEN q$ + ".dat" FOR INPUT AS #1
FOR i = 1 TO 25
INPUT #1, vh$(i)
NEXT i
 FOR i = 1 TO 75
 INPUT #1, si(i), su(i), sm(i)
 NEXT i
 FOR i = 1 TO 30
 INPUT #1, tran$(i), mess$(i), KY$(i), BS(i), CS(i), st(i), df$(i)
 NEXT i
RETURN
8 ' Load and display picture
GET (2, 2)-(180, 100), b
DEF SEG = VARSEG(b(1))
BLOAD q$ + ".pic", 0
PUT (5, 5), b, PSET
RETURN
10 ' Draw screen
FOR i = 1 TO 4
LINE (5 - i, 5 - i)-(315 + i, 195 + i), 77 + i, B
NEXT i
FOR i = 1 TO 4
LINE (5 - i, 5 - i)-(183 + i, 103 + i), 75 + i, B
NEXT i
FOR i = 1 TO 5
LINE (188, 104 + i)-(316, 104 + i), 33 + i
NEXT i
FOR i = 1 TO 5
LINE (5, 145 + i)-(183, 145 + i), 110 + i
NEXT i
FOR i = 1 TO 5
LINE (183 + i, 108)-(183 + i, 196), 45 + i
NEXT i
FOR i = 1 TO 4
LINE (210 + i, 5)-(210 + i, 104), 169 + i
NEXT i
RETURN
11 'Draw inventory boxes
FOR a = 0 TO 160 STEP 30
FOR i = 1 TO 10
LINE (4 + i + a, 107 + i)-(34 - i + a, 127 - i), i / 1.5 + 20, BF
NEXT i
NEXT a
FOR a = 0 TO 160 STEP 30
FOR i = 1 TO 10
LINE (4 + i + a, 126 + i)-(34 - i + a, 146 - i), i / 1.5 + 19, BF
NEXT i
NEXT a
RETURN
12 'Draw compass
COLOR 102
LOCATE 15, 26: PRINT "NW    N    NE"
COLOR 103
LOCATE 19, 26: PRINT "W           E"
COLOR 104
LOCATE 24, 26: PRINT "SW    S    SE";
RETURN
13 CLOSE : OPEN "Cursor.pct" FOR INPUT AS #1
 FOR i = 0 TO 250
 INPUT #1, c(i), d(i), e(i), f(i), g(i)
 NEXT i
 CLOSE
 PUT (189, 4), c, PSET: PUT (189, 24), d, PSET
 PUT (189, 44), e, PSET: PUT (189, 64), f, PSET
 PUT (189, 84), g, PSET
RETURN
' Get input & move cursor
15 PUT (j, k), a, XOR
16 DEF SEG = 0: POKE 1047, 32: a$ = INKEY$
IF a$ = "" THEN 16
PUT (j, k), a, XOR
IF a$ = "8" THEN k = k - ig
IF a$ = "5" THEN ig = ig + 4: IF ig = 12 THEN ig = 4
IF a$ = "2" THEN k = k + ig
IF a$ = "6" THEN j = j + ig
IF a$ = "4" THEN j = j - ig
IF a$ = "7" THEN j = j - ig: k = k - ig
IF a$ = "1" THEN j = j - ig: k = k + ig
IF a$ = "3" THEN j = j + ig: k = k + ig
IF a$ = "9" THEN j = j + ig: k = k - ig
IF a$ = "q" THEN END
IF j < 6 THEN j = 6 ELSE IF j > 310 THEN j = 310
IF k < 6 THEN k = 6 ELSE IF k > 190 THEN k = 190
GOTO 15
