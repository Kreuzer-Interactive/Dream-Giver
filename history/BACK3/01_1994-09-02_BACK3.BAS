SCREEN 13, 0
GOSUB 782
0 CLEAR 16000!: DEFINT A-E
DEF SEG = 30665
fe$ = "n"
 CLS
1 DIM B(10400): DIM a(15)
DIM c(10400)
DIM h(500): DIM i(500): DIM g(500)
  DIM su(100): DIM sm(100)
  DIM si(100): DIM col(300)
  DIM cl(5)
  DIM word$(50): DIM low(50)
  GOSUB 490
  RANDOMIZE TIMER
3 DRAW "bm1,1c11r1": GET (1, 1)-(1, 1), a
4 REM k(400)
5 CLS : a = 100: B = 160
gk = 1: fca$ = "z"
 LINE (1, 1)-(181, 101), 5, B
 LINE (181, 20)-(201, 1), 1, B: LINE (181, 20)-(201, 40), 1, B: LINE (181, 40)-(201, 60), 1, B
 LINE (181, 60)-(201, 80), 1, B: LINE (181, 80)-(201, 100), 1, B
 q$ = "Type in name"
7 f = 0
8 e$ = "n"
9 s = 1
COLOR 42
GOSUB 120
10 a$ = INKEY$: IF a$ = "" THEN GOTO 70
IF a$ = "-" THEN d = d - 1: IF f <> 0 THEN f = f - 1: DRAW "c=" + VARPTR$(d)
IF a$ = "=" THEN d = d + 1: IF f <> 0 THEN f = f + 1: DRAW "c=" + VARPTR$(d)
IF fd <> d THEN LINE (206, 1)-(209, 3), d, BF: fd = d: LINE (B, a)-(B, a), POINT(B, a)
DEF SEG = 0: POKE 1047, 32
12 IF a$ = "." THEN IF SIZ = 0 THEN GOTO 300 ELSE SIZ = 0: f = d: DRAW "c=" + VARPTR$(f): a$ = "5": GOTO 61
15 IF a$ = "6" THEN IF f <> 0 OR e$ = "y" THEN DRAW "r=" + VARPTR$(s): B = B + s ELSE B = B + s
IF a$ = "i" THEN d = POINT(B, a)
20 IF a$ = "8" THEN IF f <> 0 OR e$ = "y" THEN DRAW "u=" + VARPTR$(s): a = a - s ELSE a = a - s
25 IF a$ = "2" THEN IF f <> 0 OR e$ = "y" THEN DRAW "d=" + VARPTR$(s): a = a + s ELSE a = a + s
30 IF a$ = "4" THEN IF f <> 0 OR e$ = "y" THEN DRAW "l=" + VARPTR$(s): B = B - s ELSE B = B - s
32 IF a$ = "c" THEN LOCATE 15, 1: PRINT "Goto click?": zx$ = INKEY$: IF zx$ = "" THEN GOTO 32 ELSE IF zx$ = "y" THEN 400 ELSE LOCATE 15, 1: PRINT "                 "
35 IF a$ = "1" THEN IF f <> 0 OR e$ = "y" THEN DRAW "g=" + VARPTR$(s): a = a + s: B = B - s ELSE a = a + s: B = B - s
37 IF a$ = "n" THEN LOCATE 15, 1: PRINT "New?": zx$ = INKEY$: IF zx$ = "" THEN 37 ELSE IF zx$ = "y" THEN 5 ELSE LOCATE 15, 1: PRINT "    "
39 IF a$ = "\" THEN GET (2, 2)-(200, 100), c: GOSUB 350
40 IF a$ = "9" THEN IF f <> 0 OR e$ = "y" THEN DRAW "e=" + VARPTR$(s): a = a - s: B = B + s ELSE a = a - s: B = B + s
42 IF a$ = "`" THEN GOSUB 220
IF a$ = "f" THEN IF fe$ = "y" THEN fe$ = "n" ELSE fe$ = "y"
IF a$ = "?" THEN GOSUB 184
45 IF a$ = "7" THEN IF f <> 0 OR e$ = "y" THEN DRAW "h=" + VARPTR$(s): a = a - s: B = B - s ELSE a = a - s: B = B - s
50 IF a$ = "3" THEN IF f <> 0 OR e$ = "y" THEN DRAW "f=" + VARPTR$(s): a = a + s: B = B + s ELSE a = a + s: B = B + s
IF fr$ = "y" THEN PUT (B, a), B, PSET
IF a$ = "t" THEN ft = POINT(B, a)
IF a$ = "y" THEN fy = POINT(B, a)
IF a$ = "!" THEN 188
IF a$ = "]" THEN IF fr$ = "" THEN fr$ = "y" ELSE fr$ = ""
IF fe$ = "n" THEN 57
FOR gf = 0 TO 4
FOR g = 0 TO 4
IF POINT(B + gf, a + g) = ft THEN PSET (B + gf, a + g), fy
NEXT g
NEXT gf
57 IF a$ = "<" THEN LOCATE 15, 1: PRINT "Restore image?": c$ = INKEY$: IF c$ = "" THEN 57 ELSE IF c$ = "y" THEN PUT (2, 2), c, PSET:  ELSE LOCATE 15, 1: PRINT "                    "
55 IF a$ = "g" THEN GOSUB 320
56 IF a$ = "d" THEN GOSUB 325
IF a$ = "e" THEN GOSUB 182
IF a$ = "@" THEN GOSUB 330
IF a$ = "%" THEN LOCATE 15, 1: INPUT gk: LOCATE 15, 1: PRINT "             "
58 IF a$ = "s" THEN GOSUB 150
59 IF a$ = "b" THEN LOCATE 15, 1: INPUT c: COLOR c
60 IF SIZ = 1 THEN 70
61 IF a$ = "5" AND f <> 0 THEN DRAW "c0": IF SIZ = 0 THEN d = f: f = 0: a$ = "" ELSE f = 0: a$ = ""
65 IF a$ = "5" AND f = 0 THEN DRAW "c=" + VARPTR$(d): f = d: GOTO 100
70 ON ERROR GOTO 200
IF f = 0 AND e$ = "n" THEN PUT (B, a), a, XOR
72 IF f = 0 AND e$ = "y" AND SIZ = 0 THEN DRAW "c3u2r2d2l2c0u2r2d2l1u1bg1"
75 IF a$ = "0" THEN s = s + 2: IF s = 5 OR s = 8 THEN s = 1
IF a$ = "$" THEN GOSUB 49
76 IF a$ = "z" THEN mz = B: mx = a
IF a$ = "{" THEN GOSUB 183
77 IF a$ = "x" THEN nz = B: nx = a
78 IF a$ = "l" THEN IF f <> 0 THEN LINE (mz, mx)-(nz, nx), f ELSE LINE (mz, mx)-(nz, nx), d
80 IF a$ = "u" THEN DRAW "c1": f = 1
83 IF a$ = "o" THEN GOSUB 101
IF a$ = "a" THEN GOSUB 185: GET (B, a)-(B + 18, a + 18), B
85 IF a$ = CHR$(13) THEN 115
88 IF a$ = "r" THEN GOSUB 260
IF a$ = "(" THEN GOSUB 232
IF a$ = ")" THEN GOSUB 242
91 IF a$ = "k" THEN GOSUB 800
IF a$ = "S" THEN GOSUB 552
93 IF a$ = "+" THEN IF s <> 6 THEN s = 6 ELSE s = 1
95 IF a$ = "*" THEN GET (2, 2)-(200, 100), c: GOTO 140
96 IF a$ = "q" THEN LOCATE 15, 1: PRINT "Really quit?": ad$ = INKEY$: IF ad$ = "" THEN 96 ELSE IF ad$ = "y" THEN SYSTEM ELSE LOCATE 15, 1: PRINT "                 "
97 IF f = 0 AND e$ = "n" AND SIZ = 0 THEN PUT (B, a), a, XOR
99 IF a$ = "/" AND SIZ = 0 THEN IF e$ = "y" THEN e$ = "n" ELSE e$ = "y"
100 GOTO 10
49 FOR i = 1 TO 256: col(i) = 0
NEXT i
FOR i = 3 TO 181
FOR d = 3 TO 101
col(POINT(i, d)) = 1
NEXT d
NEXT i
tc = 0
FOR i = 0 TO 256
IF col(i) = 1 THEN tc = tc + 1
NEXT i: LOCATE 17, 1: PRINT tc
RETURN
101 LOCATE 15, 1: PRINT "What color   "
INPUT cl
204 DRAW "c=" + VARPTR$(cl): f = cl
LOCATE 15, 1: PRINT "             ": LOCATE 16, 1: PRINT "      "
RETURN
102 LOCATE 15, 1: INPUT f
105 IF f > 250 THEN 102
108 DRAW "c=" + VARPTR$(f)
110 GOTO 10
115 LOCATE 15, 1: INPUT q
125 CIRCLE (B, a), q, f
130 GOTO 100
140 LINE (B, a)-(B, a), 0
LINE (1, 1)-(181, 101), f, B
141 PAINT (B, a), f, f
145 GOTO 100
150 LOCATE 15, 1: PRINT q$; : INPUT f$
IF f$ = "a" OR f$ = "A" THEN RETURN
IF f$ <> "" THEN q$ = f$
GOTO 778
    ON ERROR GOTO 700
    OPEN q$ + ".pac" FOR INPUT AS #1
    INPUT #1, xzc, zxn
153 LOCATE 15, 1: PRINT "Save over previous picture?": a$ = INKEY$: IF a$ = "" THEN 153
    IF a$ = "y" THEN 151 ELSE ON ERROR GOTO 200: GOTO 10
151 CLOSE : LOCATE 15, 1
152 PRINT "                                "
155 DEF SEG = &HB800
160 BSAVE q$ + ".pic", 0, &H4000
165 OPEN q$ + ".pac" FOR OUTPUT AS #1
170 GOSUB 641
175 CLOSE
    GOTO 680
180 END
182 LOCATE 10, 30: INPUT mel
LINE (1, 110)-(320, 200), 0, BF
FOR axc = mx TO nx STEP 1
FOR ixc = mz TO nz STEP 1
IF gk = 2 THEN LINE (180 - (axc - mx) * mel, 181 - (ixc - mz) * mel)-(180 - (axc - mx) * mel - (mel - .9), 181 - (ixc - mz) * mel - (mel - .9)), POINT(ixc, axc), BF
IF gk = 3 THEN LINE (1 + (ixc - mz) * mel, 180 - (axc - mx) * mel)-(1 + (ixc - mz) * mel - (mel - .9), 180 - (axc - mx) * mel - (mel - .9)), POINT(ixc, axc), BF
IF gk = 1 THEN LINE (1 + (ixc - mz) * mel, 120 + (axc - mx) * mel)-(1 + (ixc - mz) * mel - (mel - .9), 120 + (axc - mx) * mel - (mel - .9)), POINT(ixc, axc), BF
IF gk = 4 THEN LINE (181 - (ixc - mz) * mel, 120 + (axc - mx) * mel)-(181 - (ixc - mz) * mel - (mel - .9), 120 + (axc - mx) * mel - (mel - .9)), POINT(ixc, axc), BF
IF 120 + (axc - mx) * mel > 200 THEN RETURN
NEXT ixc: NEXT axc
RETURN
183 mel = 1.8: mx = 100: nx = 1: mz = 1: nz = 320
FOR axc = 100 TO 1 STEP -1
FOR ixc = 1 TO 320 STEP 1
LINE (1 + (ixc - mz) * mel, 200 + (axc - mx) * mel)-(1 + (ixc - mz) * mel - (mel - .9), 200 + (axc - mx) * mel - (mel - .9)), POINT(ixc, axc), BF
NEXT ixc: NEXT axc
RETURN
232 FOR i = mx TO nx STEP 1
FOR d = mz TO nz STEP 1
IF POINT(d, i) <> 0 THEN IF POINT(d, i) > 15 AND POINT(d, i) < 30 THEN PSET (d, i), POINT(d, i) - 1 ELSE PSET (d, i), POINT(d, i) + 1
NEXT d
NEXT i
RETURN
242 FOR i = mx TO nx STEP 1
FOR d = mz TO nz STEP 1
IF POINT(d, i) <> 0 THEN IF POINT(d, i) > 15 AND POINT(d, i) < 30 THEN PSET (d, i), POINT(d, i) + 1 ELSE PSET (d, i), POINT(d, i) - 1
NEXT d
NEXT i
RETURN
184 FOR mel = .1 TO 4 STEP .15
FOR axc = mx TO nx STEP 1
FOR ixc = mz TO nz STEP 1
LINE (1 + (ixc - mz) * mel, 120 + (axc - mx) * mel)-(1 + (ixc - mz) * mel - (mel - .9), 120 + (axc - mx) * mel - (mel - .9)), POINT(ixc, axc), BF
NEXT ixc: NEXT axc
NEXT mel
LINE (1, 110)-(320, 200), 0, BF: RETURN
185 LOCATE 15, 1: PRINT "Which box?": INPUT i
x(i) = B: y(i) = a
RETURN
188 CLS
LOCATE 1, 1: PRINT "Make Timeline"
PRINT "Reset time in seconds": INPUT fit
FOR i = 1 TO 5
PRINT "Cell #"; i; " appearence time 1"
INPUT qa(i)
PRINT "Cell #"; i; " appearence time 2"
INPUT qb(i)
NEXT i
189 OPEN q$ + ".dat" FOR OUTPUT AS #1
GOSUB 895
END
RETURN
200 IF B > 319 THEN B = 319
201 IF B < 1 THEN B = 1
205 IF a < 1 THEN a = 1
210 IF a > 199 THEN a = 199
211 SOUND 400, 1: SOUND 200, .5
215 RESUME 10
220 pa = a \ 8: pb = B \ 8
221 LOCATE pa, pb: PRINT ".": a$ = INKEY$: IF a$ = "" THEN 221
222 LOCATE pa, pb: PRINT " "
223 IF a$ = CHR$(8) THEN a$ = "4"
225 IF a$ = "8" THEN pa = pa - 1: GOTO 221
230 IF a$ = "4" THEN pb = pb - 1: GOTO 221
235 IF a$ = "6" THEN pb = pb + 1: GOTO 221
240 IF a$ = "2" THEN pa = pa + 1: GOTO 221
245 IF a$ = "`" THEN RETURN
250 LOCATE pa, pb: PRINT a$
252 a$ = "6": GOTO 235
260 CLS
275 FILES "*.pic"
280 CLOSE : INPUT q$
    GOTO 780
284 CLS
285 DEF SEG = &HB800
290 BLOAD q$ + ".pic", 0: GOTO 10
300  SIZ = 1: DRAW "c0": IF f <> 0 THEN d = f: f = 4: GOTO 10:  ELSE f = 4: a$ = "": GOTO 10
320 GET (mz, mx)-(nz, nx), B: RETURN
325 PUT (B, a), B, OR: RETURN
350 tile$ = ""
352 FOR i = ft TO fy
354 tile$ = tile$ + CHR$(i)
356 NEXT i
LINE (1, 1)-(181, 101), f, B
360 PAINT (B, a), tile$, f
370 tile$ = ""
375 RETURN
120 FOR i = 1 TO 120
LINE (i + 30, 103)-(i + 30, 104), i
NEXT i
FOR i = 121 TO 255
LINE (i - 95, 105)-(i - 95, 106), i
NEXT i
RETURN
400 '-------------Click starts----------------
401 ON ERROR GOTO 820
    tr$ = "n"
    fca$ = "c"
440 SCREEN 13
    FILES "*.pic"
450 INPUT q$
    GOSUB 709
453 CLOSE
454 CLS : B = 50: dd = 50: GOTO 500
455 GOSUB 780
RETURN
462 LOCATE 16, 1: PRINT "                                       "
464 LOCATE 17, 1: PRINT "                                       "
465 LOCATE 18, 1: PRINT "                                       "
466 LOCATE 19, 1: PRINT "                                       "
470 RETURN
490 DIM CS(31): DIM bs(31): DIM mess$(31)
495 DIM tran$(31): DIM ky$(31): DIM df$(31)
498 DIM st(31): DIM vh$(30)
FOR i = 1 TO 25
vh$(i) = "                                              "
NEXT i
RETURN
500 CQ = CQ + 1
502 IF CQ > 30 THEN 525
503 INPUT "More"; a$
504 IF a$ = "n" OR a$ = "no" OR a$ = "N" OR a$ = "NO" THEN 525 ELSE GOSUB 455
505 LOCATE 15, 1: PRINT "Special #"; CQ
508 GOSUB 462: LOCATE 16, 1: PRINT "What number can`t be set?"
510 LOCATE 17, 1: INPUT CS(CQ)
512 GOSUB 462: LOCATE 16, 1: PRINT "What # must be set?"
514 INPUT bs(CQ)
516 GOSUB 462: LOCATE 16, 1: PRINT "What gets set?"
518 INPUT st(CQ)
520 GOSUB 462: LOCATE 16, 1: PRINT "What is displayed?"
LOCATE 17, 15: PRINT CHR$(219): LOCATE 17, 27: PRINT CHR$(219)
LOCATE 17, 39: PRINT CHR$(219)
522 INPUT mess$(CQ)
523 GOSUB 462: LOCATE 16, 1: PRINT "What key activates?": INPUT ky$(CQ)
524 GOSUB 462: LOCATE 16, 1: PRINT "Picture transported to?": INPUT tran$(CQ)
    GOSUB 462: LOCATE 16, 1: PRINT "Extra info?": INPUT df$(CQ): GOTO 500
525 CLS
GOSUB 780
565 DRAW "c51bm1,1r3d3l3u2r1d1r1u1"
570 GET (1, 1)-(4, 4), a
571 DRAW "bm200,6c2r75"
572 PUT (B, dd), a, XOR
574 a$ = INKEY$: IF a$ = "" THEN 574
575 PUT (B, dd), a, XOR
    IF tar$ = "y" AND a$ <> "t" THEN GOSUB 815
579 IF a$ = "2" THEN dd = dd + 4
585 IF a$ = "8" THEN dd = dd - 4
590 IF a$ = "4" THEN B = B - 4
    IF a$ = "7" THEN B = B - 4: dd = dd - 4
    IF a$ = "9" THEN B = B + 4: dd = dd - 4
    IF a$ = "1" THEN B = B - 4: dd = dd + 4
    IF a$ = "3" THEN B = B + 4: dd = dd + 4
    IF a$ = "f" THEN GOSUB 810
    IF a$ = "t" THEN IF tar$ = "n" THEN tar$ = "y": INPUT ssm ELSE tar$ = "n"
592 IF a$ = "s" THEN GOSUB 890
    IF a$ = "d" THEN 790
593 IF a$ = "e" THEN LOCATE 16, 1: PRINT "Exit click?": a$ = INKEY$: IF a$ = "" THEN a$ = "e": GOTO 593 ELSE IF a$ = "y" THEN RUN
595 IF a$ = "6" THEN B = B + 4
596 IF a$ = CHR$(13) THEN IF gs < 75 THEN GOSUB 610 ELSE BEEP
600 GOTO 572
610 LOCATE 16, 1
614 PRINT "What special?"
615 INPUT i
621 IF MID$(vh$(dd \ 4 + 1), B \ 4 + 1, 1) = " " THEN MID$(vh$(dd \ 4 + 1), B \ 4 + 1, 1) = CHR$(i + 96): GOTO 625
635 IF si(gs) <> 0 THEN gs = gs + 1: GOTO 635
622 si(gs) = B: su(gs) = dd
624 sm(gs) = i: gs = gs + 1
625 LOCATE 16, 1: PRINT "       "
DRAW "bm275,6c0l=" + VARPTR$(gs)
630 RETURN
640 OPEN q$ + ".pac" FOR OUTPUT AS #1
    GOSUB 641
    GOTO 680
641 WRITE #1, c, ia, ib, ic
645 CLOSE : RETURN
680 PRINT "Edit another file?"
682 a$ = INKEY$: IF a$ = "" THEN 682
684 IF a$ = "y" THEN RUN
685 IF a$ = "n" THEN SYSTEM
687 PRINT "Type y or n": GOTO 682
709 ' Loads screen's push/open/use/look
CLOSE
OPEN q$ + ".dat" FOR INPUT AS #1
INPUT #1, fit
FOR i = 1 TO 5
INPUT #1, qa(i), qb(i), x(i), y(i)
NEXT i
INPUT #1, gen$, da$(1), da$(2), da$(3), da$(4), da$(5), da$(6)
FOR i = 1 TO 25
INPUT #1, vh$(i)
NEXT i
 FOR i = 1 TO 75
 INPUT #1, si(i), su(i), sm(i)
 NEXT i
 FOR i = 1 TO 30
 INPUT #1, tran$(i), mess$(i), ky$(i), bs(i), CS(i), st(i), df$(i)
 NEXT i
RETURN
790 LOCATE 16, 1: INPUT i
    LOCATE 17, 1: PRINT "                                                                "
    LOCATE 17, 1: PRINT mess$(i)
    GOTO 593
700 ON ERROR GOTO 200
    RESUME 151
800 LOCATE 15, 1: PRINT "Really kill image? Y/n"
a$ = INKEY$: IF a$ = "" THEN 800
IF a$ = "Y" THEN KILL q$ + ".pic": CLOSE : KILL q$ + ".dat"
LOCATE 15, 1: PRINT "                         "
RETURN
810 LOCATE 16, 1: PRINT "      "
    FOR i = 0 TO 100
    IF si(i) = B AND su(i) = dd THEN LOCATE 16, 1: PRINT sm(i); "    "
    NEXT i
    RETURN
815 i = ssm: SOUND 100, .1
    GOTO 621
820 B = 50: dd = 50: BEEP
    LOCATE 20, 1: PRINT ERL, ERR
    RESUME 572
778 GET (2, 2)-(90, 78), c
  DEF SEG = VARSEG(c(1))
  BSAVE q$ + ".pic", 0, 7200
  GOSUB 895
  RETURN
780 CLS
GET (2, 2)-(200, 100), c
DEF SEG = VARSEG(c(1))
781 BLOAD q$ + ".pic", 0
882 PUT (2, 2), c, PSET
883 LINE (1, 1)-(181, 101), 5, B
LINE (181, 20)-(201, 1), 1, B: LINE (181, 20)-(201, 40), 1, B: LINE (181, 40)-(201, 60), 1, B
LINE (181, 60)-(201, 80), 1, B: LINE (181, 80)-(201, 100), 1, B
ON ERROR GOTO 900
IF fca$ <> "c" THEN GOSUB 709
884 GOSUB 120
ON ERROR GOTO 200
RETURN
900 RESUME 884
782 CLOSE
LOCATE 1, 1: PRINT "Figuring palette"
OPEN "256colo.pal" FOR INPUT AS #1
FOR i = 1 TO 255 STEP 1
INPUT #1, p
IF p = 0 AND i > 10 THEN i = 255
PALETTE i + 16, p
NEXT i
CLOSE
LOCATE 1, 1: PRINT "   "
RETURN
890 CLOSE : GOSUB 891
895 RETURN
LOCATE 16, 1: PRINT "Saving specials"
CLOSE
OPEN q$ + ".dat" FOR OUTPUT AS #1
WRITE #1, fit
FOR i = 1 TO 5
WRITE #1, qa(i), qb(i), x(i), y(i)
NEXT i
WRITE #1, gen$, da$(1), da$(2), da$(3), da$(4), da$(5), da$(6)
FOR i = 1 TO 25
WRITE #1, vh$(i)
NEXT i
 FOR i = 1 TO 75
 WRITE #1, si(i), su(i), sm(i)
 NEXT i
 FOR i = 1 TO 30
 WRITE #1, tran$(i), mess$(i), ky$(i), bs(i), CS(i), st(i), df$(i)
 NEXT i
RETURN
891 LOCATE 19, 24: PRINT "³"
LOCATE 15, 1: PRINT gen$: fr$ = gen$
LOCATE 20, 1: INPUT gen$
IF gen$ = "" THEN gen$ = fr$
FOR i = 1 TO 6: PRINT da$(i); : NEXT i
PRINT "Enter movable directions"
FOR i = 1 TO 6: LOCATE 16 + i, 1: PRINT "                   ": LOCATE 16 + i, 1: INPUT da$(i): NEXT i
RETURN
330 GET (2, 2)-(22, 20), h
GET (23, 2)-(41, 20), i
GET (42, 2)-(61, 20), g
FOR i = 60 TO 15 STEP -2
PUT (230, i), h, PSET
FOR jk = 1 TO 4000: NEXT jk: i = i - 3
PUT (230, i), i, PSET
FOR jk = 1 TO 4000: NEXT jk: i = i - 3
PUT (230, i), g, PSET
FOR jk = 1 TO 4000: NEXT jk: i = i - 3
PUT (230, i), i, PSET
FOR jk = 1 TO 4000: NEXT jk: i = i - 3
NEXT i
RETURN
552 LOCATE 17, 1: PRINT "Spacing words please wait......"
FOR i = 0 TO 31: IF i = 0 THEN a$ = "b" ELSE a$ = "a"
IF a$ <> "b" THEN mess$(i) = mess$(i) + " " ELSE gen$ = gen$ + " "
 f$ = ""
IF a$ = "b" THEN cv = 20: a$ = gen$ ELSE a$ = mess$(i): ly = i: cv = 11
cnt = 1: lf = 0: i = 0: f$ = "": tc = 0
FOR B = 1 TO 140
IF MID$(a$, B, 1) = " " THEN word$(cnt) = MID$(a$, lf + 1, B - lf - 1): low(cnt) = B - lf - 1: lf = B: cnt = cnt + 1
NEXT B
word$(cnt) = ""
53 i = i + 1
gv = tc: tc = tc + low(i)
IF tc > cv THEN FOR jk = 1 TO cv + 1 - gv: f$ = f$ + " ": NEXT jk: tc = 0: f$ = f$ + word$(i): tc = tc + low(i): GOTO 53
IF tc - low(i) <> 0 THEN f$ = f$ + " ": tc = tc + 1
f$ = f$ + word$(i)
IF i < (cnt - 1) THEN 53
i = ly
IF cv = 20 THEN gen$ = f$ ELSE mess$(i) = f$
NEXT i
RETURN
