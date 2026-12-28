DIM mess$(150): DIM word$(100): DIM low(100): DIM lk(100)
OPEN "ob1.dat" FOR INPUT AS #1
FOR i = 1 TO 62
INPUT #1, lk(i), mess$(i)
NEXT i
FOR i = 1 TO 62
mess$(i) = mess$(i) + " "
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
CLOSE
OPEN "ob1.dat" FOR OUTPUT AS #1
FOR i = 1 TO 62
WRITE #1, lk(i), mess$(i)
NEXT i
