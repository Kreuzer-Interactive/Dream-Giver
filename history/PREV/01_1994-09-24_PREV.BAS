SCREEN 13
g = 4: f = 13000
DEFINT A-B
DIM b(12000): DIM a(5000)
OPEN "256colo.pal" FOR INPUT AS #1
FOR i = 1 TO 255 STEP 1
INPUT #1, p
IF p = 0 AND i > 10 THEN i = 255
PALETTE i + 16, p
NEXT i
CLOSE
FOR i = 0 TO 13
LINE (320 - i * 5.3, 200 - i * 3.65)-(1 + i * 5.3, 10 + i * 3.65), i + 17, BF
NEXT i
COLOR 44
LOCATE 1, 17: PRINT "PREVIEW"
i = 1
5 IF i = 1 THEN q$ = "dremdrk2"
IF i = 2 THEN q$ = "dremdrk3"
IF i = 3 THEN q$ = "terc6"
IF i = 4 THEN q$ = "dream26"
IF i = 5 THEN q$ = "dream23"
IF i = 6 THEN q$ = "base5"
IF i = 7 THEN q$ = "cty16"
IF i = 8 THEN q$ = "apar6"
IF i = 9 THEN q$ = "apar3"
IF i = 10 THEN q$ = "terc3"
IF i = 11 THEN q$ = "apar4"
IF i = 12 THEN q$ = "terc2"
IF i = 13 THEN q$ = "cty14"
IF i = 14 THEN q$ = "base3"
IF i = 15 THEN q$ = "cty17"
IF i = 17 THEN q$ = "cty11"
IF i = 18 THEN q$ = "sub4"
GET (2, 2)-(180, 100), b
DEF SEG = VARSEG(b(1))
BLOAD q$ + ".pic", 0
PUT (60, 53), b, PSET
i = i + 1: IF i > 15 THEN i = 1: g = g - 1: IF g = 0 THEN CLS : END
FOR f = f TO f - 30 STEP -10
IF t > .98 THEN 7
SOUND f, 1 - t
SOUND RND * 500 + 50, 1 - t
SOUND 15000 - f, 1 - t
SOUND 100, 1 - t
t = t + .01
NEXT f
GOTO 5
7 DEF SEG = VARSEG(b(1))
BLOAD "title3.pic", 0
PUT (60, 53), b, PSET
SOUND 50, 1
END
